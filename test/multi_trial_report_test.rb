# frozen_string_literal: true

require "test_helper"
require "json"
require "tmpdir"

class MultiTrialReportTest < FRIDAYTest
  test "aggregates Pass@1 Pass@k Wilson latency limit from synthetic summaries" do
    Dir.mktmpdir("mtr") do |tmpdir|
      trials = (1..5).map { |i| { "name" => "a", "trial" => i, "scored" => true, "pass_at_1" => i >= 3, "rung" => "L1", "wall_ms" => 100 * i } }
      trials << { "name" => "b", "trial" => 1, "scored" => true, "pass_at_1" => false, "rung" => "L2", "workflow_tier" => "T2", "wall_ms" => 900 }
      path = File.join(tmpdir, "runs", "syn", "summary.json")
      FileUtils.mkdir_p(File.dirname(path))
      File.write(path, JSON.generate("model_id" => "gemma4-4b", "scenario" => "carnelian-enrichment", "tasks" => trials))
      p = FRIDAY::MultiTrialReport.build(FRIDAY::MultiTrialReport.load_summaries([ tmpdir ]), k: 5)
      t1 = p["by_model_tier"].find { |r| r["tier"] == "T1" }
      assert_in_delta 0.0, t1["pass_at_1"]; assert_in_delta 1.0, t1["pass_at_k"]
      assert t1["wilson_95"]; assert_equal 300, t1["wall_ms_p50"]
      assert_equal "T1", p["limits"].first["limit"]
      assert_match(/gemma4-4b/, FRIDAY::MultiTrialReport.render_markdown(p))
    end
  end
end
