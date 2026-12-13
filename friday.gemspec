# frozen_string_literal: true

require_relative "lib/friday/version"

Gem::Specification.new do |spec|
  spec.name          = "friday-eval"
  spec.version       = FRIDAY::VERSION
  spec.authors       = ["bstruong"]
  spec.email         = ["bstruong@users.noreply.github.com"]
  spec.summary       = "Headless evaluation and benchmarking harness for LLMs and productivity and personal-finance chat agents"
  spec.description   = "Deterministic scenario runner, multi-turn repair supervisor, and qualification engine for evaluating local and cloud LLMs."
  spec.homepage      = "https://github.com/bstruong/friday"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.2.0"

  # Strict packaging allowlist: package the harness library and CLI only
  spec.files = Dir["lib/**/*.rb", "bin/friday", "README.md", "CONVENTIONS.md", "AGENTS.md"]
  spec.bindir        = "bin"
  spec.executables   = ["friday"]
  spec.require_paths = ["lib"]

  # Zero production runtime dependencies (Ruby standard library only)
end
