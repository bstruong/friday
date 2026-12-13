# frozen_string_literal: true

require "test_helper"

class OptionalBaseAppTest < FRIDAYTest
  test "email-triage loads with nil base_app_dir" do
    scenario = FRIDAY::Scenario.load("email-triage")
    assert_nil scenario.base_app_dir
  end

  test "Sandbox.provision creates empty workspace when library_dir nil" do
    scenario = FRIDAY::Scenario.load("email-triage", only_task: "triage-fill-template")
    task = scenario.tasks.first
    sandbox = FRIDAY::Sandbox.provision(task, library_dir: nil)
    assert File.directory?(sandbox.path)
    assert_path_exists File.join(sandbox.path, "tmp")
  ensure
    sandbox&.teardown!
  end
end
