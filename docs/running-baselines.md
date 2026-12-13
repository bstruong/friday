# Running baselines

Graded campaigns live in `scripts/run_baseline.sh`. Point `LLM_BASE_URL` at any
OpenAI-compatible server (`http://localhost:8080/v1` or `http://llm.example.internal:8080/v1`).
Do not commit run output.

## Carnelian + Circles baseline

```bash
export LLM_BASE_URL=http://localhost:8080/v1
export FRIDAY_MODELS=your-model-id
./scripts/run_baseline.sh --dry-run   # resolved config; no evals
./scripts/run_baseline.sh             # shipping + measurement + qualify
```

Default scenarios: `carnelian-enrichment`, `carnelian-analyze-suggest`,
`circles-ats-triage`. Graders are unchanged.

## Environment

| Variable | Default | Notes |
|----------|---------|--------|
| `LLM_BASE_URL` | `http://localhost:8080/v1` | Also accepts `OPENAI_BASE_URL` |
| `LLM_API_KEY` | unset | Optional; mapped to `OPENAI_API_KEY`; never printed |
| `FRIDAY_MODELS` | *(required)* | Comma-separated model ids. Or set `FRIDAY_MODEL` for one |
| `FRIDAY_SCENARIOS` | Carnelian + Circles (three ids above) | Comma-separated |
| `FRIDAY_ROOT` | this repo | Harness + `scenarios/` |
| `FRIDAY_REPO` | same as `FRIDAY_ROOT` | Alias if `FRIDAY_ROOT` unset |
| `FRIDAY_OUTPUT_DIR` | `${XDG_STATE_HOME:-$HOME/.local/state}/friday/runs` | Results/reports/logs; gitignored if inside the clone |
| `FRIDAY_TRIALS` | `1` | Trials per task |
| `FRIDAY_TIMEOUT` | `3600` | Seconds per `bin/friday` invocation (`timeout(1)`) |
| `FRIDAY_CONCURRENCY` | `1` | Must be `1` |
| `FRIDAY_REQUIRE_HEALTH` | `0` | If `1`, GET `$LLM_BASE_URL/../health` before runs |
| `FRIDAY_HEALTH_TIMEOUT` | `5` | Seconds for that health check |

`--dry-run` prints the table values (`LLM_API_KEY=set` or `unset`) and exits.
