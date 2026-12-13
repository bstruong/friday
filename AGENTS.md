# FRIDAY — Agent & Harness Conventions

Headless evaluation harness for productivity and Sapphire personal-finance **chat** evals (no Pi tool loop).

## Stack & Commands

- **Runtime:** Pure Ruby 4.0.7 CLI (`mise exec -- ruby ...`, zero runtime gems).
- **Preflight:** `mise exec -- bin/friday doctor`
- **Zero-model self-test:** `mise exec -- bin/friday oracle -s email-triage` (also `vault-extract`, …)
- **Unit tests:** `mise exec -- bundle exec rake test`
- **Lint:** `mise exec -- bundle exec rubocop`

## Core Invariants

1. **Deterministic Graders Only** — `json_schema` / `pattern_deny` (+ `FRIDAY::Grader::Money` for Sapphire). Never LLM-as-judge.
2. **Optional `base_app`** — chat ops have **no** Rails library; omit `base_app` in `scenario.yml`.
3. **Disposable vs permanent** — `results/` gitignored; do not commit run traces.
4. **Inference** — `LLM_BASE_URL` / `OPENAI_BASE_URL` / `LLAMA_SERVER_URL` only (loopback or public API). No private hosts or LAN IPs in tracked code.
5. **Synthetic fixtures** — Example Bank / Example Robotics / `example.com` / `example.local` only.
6. **Sandbox** — never mount `solution.patch` into agent-visible trees.
