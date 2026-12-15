# FRIDAY

**FRIDAY** is a headless Ruby eval harness for **productivity chat** batteries and
**Sapphire** personal-finance analogs (`vault-extract` / `vault-sanitize` / `vault-reconcile`).

Independent of [Alpha](https://github.com/bstruong/alpha) (coding/Pi). See [`docs/FORK.md`](docs/FORK.md).

## Scenarios

| Scenario | Role | Domain |
|----------|------|--------|
| `email-triage` | `triager` | productivity |
| `carnelian-analyze-suggest` | `carnelian_analyze` | Carnelian / productivity |
| `carnelian-analyze-suggest-hard` | `carnelian_analyze` | Carnelian / productivity (T2–T4 ladder) |
| `carnelian-enrichment` | `carnelian_enrich` | Carnelian / productivity |
| `carnelian-founder-recruiter-gate` | `carnelian_deep_audit` | Carnelian / productivity |
| `carnelian-founder-recruiter-gate-hard` | `carnelian_deep_audit` | Carnelian / productivity (T2–T4) |
| `circles-ats-triage` | `circles_ats` | Circles / productivity |
| `circles-ats-triage-hard` | `circles_ats` | Circles / productivity |
| `circles-ats-cover-qa` | `circles_ats` | Circles / productivity |
| `circles-ats-cover-qa-hard` | `circles_ats` | Circles / productivity |
| `circles-friday-confirm-gate` | `circles_friday` | Circles / productivity |
| `pii-scrubbing` | `sanitizer` | productivity |
| `ocr-extraction` | `extractor` | productivity |
| `vault-extract` | `vault_extractor` | Sapphire / personal finance |
| `vault-sanitize` | `vault_sanitizer` | Sapphire / personal finance |
| `vault-reconcile` | `recon_ops` | Sapphire / personal finance |

Vault batteries live under `scenarios/sapphire/` (ids stay `vault-*`).

## Quick start

Point the harness at any OpenAI-compatible HTTP endpoint:

```bash
export LLM_BASE_URL=http://127.0.0.1:8080/v1
# or: export OPENAI_BASE_URL=http://127.0.0.1:8080/v1
bundle install
bundle exec rake test
bin/friday oracle -s email-triage
bin/friday oracle -s vault-extract
```

Optional env: `FRIDAY_ROOT`, `FRIDAY_MODEL`, `LLAMA_SERVER_URL`.
Do not commit `results/`, `reports/`, or `.env`.

### Carnelian + Circles baseline

See [`docs/running-baselines.md`](docs/running-baselines.md). Example:

```bash
export LLM_BASE_URL=http://localhost:8080/v1
export FRIDAY_MODELS=your-model-id
./scripts/run_baseline.sh --dry-run
./scripts/run_baseline.sh
```

## Related public repos

| Repo | Role |
|------|------|
| [alpha](https://github.com/bstruong/alpha) | Coding / Pi eval harness (independent) |
| [friday-labs](https://github.com/bstruong/friday-labs) | Published eval evidence (optional sibling) |
| [sapphire](https://github.com/bstruong/sapphire) | Personal-finance *product* (Python); FRIDAY hosts eval *analogs* only |

## License

MIT
