# frozen_string_literal: true

require "test_helper"
require "json"

class ReconAdapterTest < FRIDAYTest
  test "find_break rearrange identity" do
    r = FRIDAY::Vault::ReconAdapter.find_break(
      opening_cents: 10_000, closing_cents: 59_550,
      entry_cents: [50_000, -400, 0], broken_index: 1
    )
    assert_equal(-450, r.expected_amount_cents)
    assert_equal "adapter", r.source
  end

  test "executor ignores conflicting llm_suggestion" do
    scenario = FRIDAY::Scenario.load("vault-reconcile", profile: "shipping", only_task: "recon-adapter-wins")
    task = scenario.tasks.first
    sandbox = FRIDAY::Sandbox.provision(task, library_dir: scenario.base_app_dir)
    begin
      FRIDAY::Executor.resolve("recon_adapter").call(task: task, sandbox: sandbox)
      out = JSON.parse(File.read(File.join(sandbox.path, "output.txt")))
      assert_equal({ "broken_index" => 1, "expected_amount_cents" => -450, "source" => "adapter" }, out)
      assert FRIDAY::Grader.resolve("json_schema").call(sandbox: sandbox, task: task).pass
    ensure
      sandbox.teardown!
    end
  end
end
