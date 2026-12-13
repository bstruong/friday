# frozen_string_literal: true

require "json"
require "uri"
require_relative "../http"

module FRIDAY
  module Engine
    # Thin HTTP client for an OpenAI-compatible inference server (llama-server, etc.).
    # Point it at LLM_BASE_URL / OPENAI_BASE_URL (default http://127.0.0.1:8080/v1).
    # Process lifecycle for the server is out of band (your own systemd/compose/job).
    class Manager
      DEFAULT_BASE_URL = "http://127.0.0.1:8080/v1"

      OPS_HINT = <<~HINT.freeze
        Inference lifecycle (start/stop of the model server) is not part of the FRIDAY gem.
        Set LLM_BASE_URL or OPENAI_BASE_URL to an OpenAI-compatible endpoint, then use
        `bin/friday engine status` to check /health. Start the server with your own
        process manager (see engine/ for optional local llama-server helpers).
      HINT

      attr_reader :base_url

      def initialize(base_url: ENV["LLM_BASE_URL"] || ENV["OPENAI_BASE_URL"] || DEFAULT_BASE_URL, **_ignored)
        @base_url = base_url.to_s.chomp("/")
      end

      def server_root_url
        base_url.sub(%r{/v1\z}, "")
      end

      def healthy?(expected_preset: nil)
        uri = URI.parse("#{server_root_url}/health")
        res = FRIDAY::Http.start(uri, open_timeout: 2, read_timeout: 3) do |http|
          http.request(Net::HTTP::Get.new(uri))
        end
        return false unless res.is_a?(Net::HTTPSuccess)

        models_uri = URI.parse("#{base_url}/models")
        res2 = FRIDAY::Http.start(models_uri, open_timeout: 2, read_timeout: 3) do |http|
          http.request(Net::HTTP::Get.new(models_uri))
        end
        return false unless res2.is_a?(Net::HTTPSuccess)

        return true if expected_preset.nil?

        body = JSON.parse(res2.body) rescue {}
        loaded_ids = Array(body["data"]).flat_map { |m| [m["id"], *Array(m["aliases"])] }.compact
        loaded_ids.any? { |id| id.to_s.include?(expected_preset.to_s) }
      rescue StandardError
        false
      end

      def status
        {
          deployment_found: false,
          running: healthy?,
          healthy: healthy?,
          base_url: base_url,
          note: "HTTP-only /health and /v1/models check against LLM_BASE_URL"
        }
      end

      def up(**)
        raise OPS_HINT
      end

      def down(**)
        raise OPS_HINT
      end

      def ensure_running!(**)
        return true if healthy?

        raise OPS_HINT
      end

      def acquire_lease!(**)
        raise OPS_HINT
      end

      def release_lease!(**)
        raise OPS_HINT
      end
    end
  end
end
