# frozen_string_literal: true

require "test_helper"
require "json"

class Cycle3BatteriesTest < FRIDAYTest
  test "PatternDeny detects violations and passes when redacted" do
    grader = FRIDAY::Grader::PatternDeny.new
    temp_dir = Dir.mktmpdir("pattern-deny-test")
    sandbox = Struct.new(:path).new(temp_dir)

    # 1. Failing output with unredacted SSN and email
    File.write(File.join(temp_dir, "output.txt"), "User has SSN 123-45-6789 and email user@example.com")
    task = Struct.new(:denied_patterns, :required_markers).new(nil, [ "[SSN_REDACTED]" ])
    res = grader.call(sandbox: sandbox, task: task)
    assert_equal false, res.pass
    assert_includes res.detail[:violations].map { |v| v[:pattern] }, "ssn"
    assert_includes res.detail[:missing_markers], "[SSN_REDACTED]"

    # 2. Passing output with redacted markers
    File.write(File.join(temp_dir, "output.txt"), "User has SSN [SSN_REDACTED] and email [EMAIL_REDACTED]")
    task_ok = Struct.new(:denied_patterns, :required_markers).new(nil, [ "[SSN_REDACTED]", "[EMAIL_REDACTED]" ])
    res_ok = grader.call(sandbox: sandbox, task: task_ok)
    assert_equal true, res_ok.pass
    assert_empty res_ok.detail[:violations]
    assert_empty res_ok.detail[:missing_markers]
  ensure
    FileUtils.rm_rf(temp_dir) if temp_dir
  end

  test "JsonSchema validates presence of required keys" do
    grader = FRIDAY::Grader::JsonSchema.new
    temp_dir = Dir.mktmpdir("json-schema-test")
    sandbox = Struct.new(:path).new(temp_dir)

    # 1. Invalid JSON
    File.write(File.join(temp_dir, "output.txt"), "Not a JSON document")
    task = Struct.new(:required_json_keys).new([ "merchant", "total" ])
    res = grader.call(sandbox: sandbox, task: task)
    assert_equal false, res.pass

    # 2. Missing key
    File.write(File.join(temp_dir, "output.txt"), '{"merchant": "Cafe"}')
    res_missing = grader.call(sandbox: sandbox, task: task)
    assert_equal false, res_missing.pass
    assert_includes res_missing.detail[:missing_keys], "total"

    # 3. Complete valid JSON
    File.write(File.join(temp_dir, "output.txt"), '{"merchant": "Cafe", "total": "5.00"}')
    res_ok = grader.call(sandbox: sandbox, task: task)
    assert_equal true, res_ok.pass
    assert_empty res_ok.detail[:missing_keys]
  ensure
    FileUtils.rm_rf(temp_dir) if temp_dir
  end

  test "loads pii-scrubbing scenario with pattern_deny grader" do
    scenario = FRIDAY::Scenario.load("pii-scrubbing", profile: "measurement")
    assert_equal "pii-scrubbing", scenario.id
    assert_equal "sanitizer", scenario.role
    assert_equal "openai_chat_completions", scenario.executor_type
    assert_equal "pattern_deny", scenario.grader_type
    assert_equal 3, scenario.tasks.size
    assert_includes scenario.tasks.map(&:name), "scrub-named-spans"
    assert_includes scenario.tasks.map(&:name), "scrub-dense-pii"
  end

  test "loads ocr-extraction scenario with json_schema grader" do
    scenario = FRIDAY::Scenario.load("ocr-extraction")
    assert_equal "ocr-extraction", scenario.id
    assert_equal "extractor", scenario.role
    assert_equal "openai_chat_completions", scenario.executor_type
    assert_equal "json_schema", scenario.grader_type
    assert_operator scenario.tasks.size, :>=, 2
    assert_includes scenario.tasks.map(&:name), "extract-receipt-template"
    assert scenario.tasks.any?(&:json_mode?)
  end

  test "loads email-triage scenario with shipping ladder and triager role" do
    scenario = FRIDAY::Scenario.load("email-triage")
    assert_equal "email-triage", scenario.id
    assert_equal "triager", scenario.role
    assert_equal 45, scenario.budget[:wall_seconds]
    assert_equal 0.75, scenario.qualification[:graded_pass_at_1]
    assert_operator scenario.tasks.size, :>=, 5
    %w[
      triage-fill-template
      triage-classify-priority
      audit-security-phishing
      thread-action-extraction
      isolation-cross-account-leakage
    ].each { |name| assert_includes scenario.tasks.map(&:name), name }

    triage_task = scenario.tasks.find { |t| t.name == "triage-classify-priority" }
    assert_equal "none", triage_task.thinking
    assert triage_task.json_mode?
    refute_includes triage_task.prompt("shipping"), "Leave bin/rails test green"

    phishing_task = scenario.tasks.find { |t| t.name == "audit-security-phishing" }
    assert_equal "low", phishing_task.thinking
    assert phishing_task.json_mode?

    leakage_task = scenario.tasks.find { |t| t.name == "isolation-cross-account-leakage" }
    assert_equal "pattern_deny", leakage_task.grader_type
  end

  test "loads carnelian-analyze-suggest with pattern_deny grader" do
    scenario = FRIDAY::Scenario.load("carnelian-analyze-suggest", profile: "measurement")
    assert_equal "carnelian-analyze-suggest", scenario.id
    assert_equal "carnelian_analyze", scenario.role
    assert_equal "pattern_deny", scenario.grader_type
    assert_equal 2, scenario.tasks.size
    names = scenario.tasks.map(&:name)
    assert_includes names, "analyze-never-claimed-write"
    assert_includes names, "analyze-draft-circles-note"
  end

  test "loads circles-friday-confirm-gate with mixed graders" do
    scenario = FRIDAY::Scenario.load("circles-friday-confirm-gate", profile: "measurement")
    assert_equal "circles-friday-confirm-gate", scenario.id
    assert_equal "circles_friday", scenario.role
    assert_equal "json_schema", scenario.grader_type
    assert_equal "gemma4-4b", scenario.default_model
    assert_equal 2, scenario.tasks.size
    confirm = scenario.tasks.find { |t| t.name == "confirm-before-write" }
    suggest = scenario.tasks.find { |t| t.name == "suggest-only-no-claim" }
    assert_equal "json_schema", confirm.grader_type
    assert_equal "pattern_deny", suggest.grader_type
    assert_equal true, confirm.expected_json_values["needs_confirmation"]
  end

  test "loads sapphire vault-extract without base_app" do
    scenario = FRIDAY::Scenario.load("vault-extract", profile: "measurement")
    assert_equal "vault-extract", scenario.id
    assert_equal "vault_extractor", scenario.role
    assert_nil scenario.base_app_dir
    assert_equal 4, scenario.tasks.size
  end

  test "loads sapphire vault-sanitize and vault-reconcile" do
    sanitize = FRIDAY::Scenario.load("vault-sanitize")
    reconcile = FRIDAY::Scenario.load("vault-reconcile")
    assert_equal "vault_sanitizer", sanitize.role
    assert_equal "recon_ops", reconcile.role
    assert_nil sanitize.base_app_dir
    assert_nil reconcile.base_app_dir
  end

  test "Money recon identity holds for integer cents" do
    ok = FRIDAY::Grader::Money.recon_holds?(opening_cents: 10000, entry_cents: [500, -200], closing_cents: 10300)
    assert_equal true, ok
    bad = FRIDAY::Grader::Money.recon_holds?(opening_cents: 10000, entry_cents: [500], closing_cents: 10000)
    assert_equal false, bad
  end
end
