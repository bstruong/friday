# Contributing to FRIDAY

## Invariants

1. Deterministic graders only (`json_schema`, `pattern_deny`, Money helpers). Never LLM-as-judge.
2. Fixtures are **synthetic only** — especially Sapphire `vault-*` (Example Bank, fake masks/SSNs).
3. No Rails apps or stubs in this repo. `base_app` is optional; chat scenarios omit it.
4. Secrets stay out of git. Run `gitleaks detect` before opening a PR.
5. Keep PRs small (prefer ≤150 LOC churn) when changing harness behavior.

## Commands

```bash
bundle install
bundle exec rake test
bundle exec rubocop
bin/friday oracle -s email-triage
bin/friday oracle -s vault-extract
```

Do not commit `results/` or `reports/`. Optional evidence archive: [friday-labs](https://github.com/bstruong/friday-labs).
