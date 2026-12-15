# frozen_string_literal: true

require "json"

module FRIDAY
  # Pass@1 / Pass@k / Wilson / latency / limit from retained summary.json trials.
  module MultiTrialReport
    module_function

    TIERS = %w[T1 T2 T3 T4].freeze
    DEFAULTS = { theta: 0.75, theta_k: 0.90, k: 5 }.freeze

    def load_summaries(paths)
      Array(paths).flat_map do |p|
        next [] unless p
        next Dir.glob(File.join(p, "**", "summary.json")).sort.map { |f| JSON.parse(File.read(f)) } if File.directory?(p)

        File.file?(p) ? [ JSON.parse(File.read(p)) ] : []
      end
    end

    def build(summaries, theta: DEFAULTS[:theta], theta_k: DEFAULTS[:theta_k], k: DEFAULTS[:k])
      k = [ k.to_i, 1 ].max
      tasks = Array(summaries).flat_map { |s| outcomes(s, k) }
      { "schema" => "friday.multi_trial_report.v1", "k" => k, "theta_pass_at_1" => theta.to_f,
        "theta_pass_at_k" => theta_k.to_f, "by_model_tier" => model_tier_rows(tasks),
        "limits" => limit_rows(tasks, theta.to_f, theta_k.to_f) }
    end

    def render_markdown(p)
      body = Array(p["by_model_tier"]).map do |r|
        w = r["wilson_95"]; band = w ? format("[%.3f, %.3f]", w[0], w[1]) : "—"
        "| `#{r["model_id"]}` | #{r["tier"]} | #{format("%.2f", r["pass_at_1"])} | #{format("%.2f", r["pass_at_k"])} | #{band} | #{r["wall_ms_p50"] || "—"} | #{r["wall_ms_p95"] || "—"} | #{r["tasks"]} |"
      end
      lim = Array(p["limits"]).map { |r| "| `#{r["model_id"]}` | `#{r["workflow"]}` | #{r["limit"]} |" }
      "# Multi-trial report\n\nk=#{p["k"]} θ_Pass@1=#{p["theta_pass_at_1"]} θ_Pass@k=#{p["theta_pass_at_k"]} (latency report-only)\n\n" \
        "| Model | Tier | Pass@1 | Pass@k | Wilson 95% | wall_ms p50 | wall_ms p95 | n |\n|---|---|---|---|---|---|---|---|\n#{body.join("\n")}\n\n" \
        "| Model | Workflow | Limit |\n|---|---|---|\n#{lim.join("\n")}\n"
    end

    def outcomes(summary, k)
      model = summary["model_id"].to_s
      wf = summary["scenario"].to_s
      ok = ->(t) { [ true, 1, 1.0 ].include?(t["pass_at_1"]) || [ true, 1, 1.0 ].include?(t["pass"]) }
      Array(summary["tasks"]).reject { |t| t["invalid"] == true || t["scored"] == false }
                             .group_by { |t| t["name"].to_s }.sort.map do |_, rows|
        rows = rows.sort_by { |t| (t["trial"] || 1).to_i }
        wt = rows.first["workflow_tier"].to_s.upcase
        tier = TIERS.include?(wt) ? wt : { "L2" => "T2", "L3" => "T3", "L4" => "T4" }.fetch(rows.first["rung"].to_s.upcase, "T1")
        { "model_id" => model, "workflow" => wf, "tier" => tier, "pass_at_1" => ok.call(rows.first),
          "pass_at_k" => rows.first(k).any? { |t| ok.call(t) }, "wall_ms" => rows.map { |t| t["wall_ms"].to_i } }
      end
    end
    private_class_method :outcomes

    def model_tier_rows(tasks)
      tasks.group_by { |t| [ t["model_id"], t["tier"] ] }.sort_by { |(m, tier), _| [ m, TIERS.index(tier) || 99 ] }.map do |(model, tier), rows|
        n = rows.size; p1 = rows.count { |t| t["pass_at_1"] }; walls = rows.flat_map { |t| t["wall_ms"] }.map(&:to_i).sort
        { "model_id" => model, "tier" => tier, "tasks" => n,
          "pass_at_1" => n.positive? ? (p1.to_f / n).round(4) : 0.0,
          "pass_at_k" => n.positive? ? (rows.count { |t| t["pass_at_k"] }.to_f / n).round(4) : 0.0,
          "wilson_95" => StatisticalProtocol.wilson_interval(p1, n)&.map { |x| x.round(4) },
          "wall_ms_p50" => walls.empty? ? nil : walls[((0.50) * (walls.size - 1)).round],
          "wall_ms_p95" => walls.empty? ? nil : walls[((0.95) * (walls.size - 1)).round] }
      end
    end
    private_class_method :model_tier_rows

    def limit_rows(tasks, theta, theta_k)
      tasks.group_by { |t| [ t["model_id"], t["workflow"] ] }.sort.map do |(model, workflow), rows|
        by_tier = rows.group_by { |t| t["tier"] }; limit = "clears T4"
        TIERS.each do |tier|
          next unless (trows = by_tier[tier])

          n = trows.size
          p1 = n.positive? ? trows.count { |t| t["pass_at_1"] }.to_f / n : 0.0
          pk = n.positive? ? trows.count { |t| t["pass_at_k"] }.to_f / n : 0.0
          (limit = tier; break) if p1 < theta || pk < theta_k
          limit = "clears #{tier}"
        end
        { "model_id" => model, "workflow" => workflow, "limit" => limit }
      end
    end
    private_class_method :limit_rows
  end
end
