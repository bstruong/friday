# frozen_string_literal: true

require "test_helper"

class EngineManagerTest < FRIDAYTest
  test "initializes as HTTP client with default base URL" do
    mgr = FRIDAY::Engine::Manager.new(base_url: FRIDAY::Engine::Manager::DEFAULT_BASE_URL)
    assert_equal "http://127.0.0.1:8080/v1", mgr.base_url
    assert_equal "http://127.0.0.1:8080", mgr.server_root_url
  end

  test "up and lease raise ops hint that lifecycle is out of band" do
    mgr = FRIDAY::Engine::Manager.new
    err = assert_raises(RuntimeError) { mgr.up(preset: "qwen36-coder-hybrid") }
    assert_match(/not part of the FRIDAY gem/i, err.message)
    assert_match(/LLM_BASE_URL|OPENAI_BASE_URL/, err.message)

    err2 = assert_raises(RuntimeError) { mgr.acquire_lease!(holder: "test") }
    assert_match(/not part of the FRIDAY gem/i, err2.message)
  end

  test "InferenceTarget still exposes wake! sleep! manager" do
    target = FRIDAY::InferenceTarget.new(
      base_url: "http://127.0.0.1:8080/v1",
      model_id: "qwen36-coder-hybrid",
      engine_preset: "qwen36-coder-hybrid"
    )

    assert_respond_to target, :wake!
    assert_respond_to target, :sleep!
    assert_instance_of FRIDAY::Engine::Manager, target.manager
  end
end
