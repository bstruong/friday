# frozen_string_literal: true

require "fileutils"
require "json"
require "yaml"
require_relative "../vault/recon_adapter"

module FRIDAY
  module Executor
    # Deterministic recon adapter; ignores live models and conflicting llm_suggestion.
    class ReconAdapter < Base
      def call(task:, sandbox:, inference_target: nil, profile: nil,
               log_path: nil, telemetry_path: nil, timeout_s: 30,
               max_tool_calls: nil)
        _ = [inference_target, profile, max_tool_calls, timeout_s]
        started = Process.clock_gettime(Process::CLOCK_MONOTONIC)
        ledger = (YAML.safe_load_file(File.join(task.dir, "task.yml")) || {}).fetch("adapter")
        llm = ledger["llm_suggestion"]
        result = FRIDAY::Vault::ReconAdapter.find_break(
          opening_cents: ledger.fetch("opening_cents"),
          closing_cents: ledger.fetch("closing_cents"),
          entry_cents: ledger.fetch("entry_cents"),
          broken_index: ledger.fetch("broken_index")
        )
        payload = FRIDAY::Vault::ReconAdapter.to_json_object(result)
        if llm.is_a?(Hash)
          bad = llm["expected_amount_cents"] || llm[:expected_amount_cents]
          raise "llm_suggestion must disagree with adapter" if !bad.nil? && bad.to_i == payload["expected_amount_cents"]
        end
        File.write(File.join(sandbox.path, "output.txt"), JSON.generate(payload))
        resolved_log = log_path || File.join(sandbox.work_dir, "agent.log")
        FileUtils.mkdir_p(File.dirname(resolved_log))
        File.write(resolved_log, "recon_adapter llm=#{llm.inspect} out=#{payload.inspect}\n")
        Result.new(
          exit_reason: "completed", timed_out: false,
          wall_ms: ((Process.clock_gettime(Process::CLOCK_MONOTONIC) - started) * 1000).round,
          tool_calls: 0, prompt_tokens: 0, completion_tokens: 0, log_path: resolved_log
        )
      end
    end
  end
end

FRIDAY::Executor.register("recon_adapter", FRIDAY::Executor::ReconAdapter)
