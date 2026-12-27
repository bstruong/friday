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

## Reproduce: cloud vs homelab

| Verify | Cloud agent | Homelab (morning/evening) |
|---|---|---|
| Unit, lint, CI | Run the verification commands in this file | Same checks via GitHub Actions or configured self-hosted runners |
| Integration needing lab services | Explicitly enabled stubs, offline mode, or recorded synthetic fixtures | Operator runs real services from a handoff checklist |
| Cluster apply or secret sealing | Open a manifest PR only; never apply or seal | Operator or Grok Bot applies after review |
| GPU or local inference | Use an explicit stub or report the check as not run | Operator runs `<gpu-node>` / local server from a handoff |

Cloud agents cannot reach the homelab. Do not create tunnels or join a VPN. If verification needs the lab, write a short handoff in the PR with the repository, commands, required permissions, and pass/fail criteria, using placeholders and never secret values. Report lab-only checks as pending until the operator confirms them.

## Shared agent skills

Read only the matching skill on demand. New skills use `name`, `description`, `triggers`, and `lane` (`cloud`, `homelab`, `either`) frontmatter, followed by Purpose, Steps, Done when, No-gos, and Public-repo placeholders.

- [public-repo-leak-check](.cursor/skills/public-repo-leak-check/SKILL.md) — before committing, pushing, or opening a PR
- [stub-vs-real](.cursor/skills/stub-vs-real/SKILL.md) — when using or reviewing stubs and offline modes

Fill in `.github/pull_request_template.md` for each PR: one-sentence Intent, Given/When/Then scenarios mapped 1:1 to ordinary tests, and cloud versus homelab verification.
