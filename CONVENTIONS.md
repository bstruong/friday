# Conventions

## Disposable output vs. permanent deliverables

The root `.gitignore` blanket-ignores `results/` (and `*.log`, `__pycache__/`,
etc.) because most benchmark projects here produce working output that's
genuinely regenerable — raw run logs, scratch check scripts, intermediate
JSON that a harness script can reproduce by running again.

**That rule doesn't distinguish disposable output from permanent
deliverables** — final reports, appendices, anything meant to be read later
rather than regenerated. If a project's actual findings end up inside a
folder literally named `results/`, they get silently excluded from `git
add`/`git status` and only survive if someone remembers to force-add them.

### The rule going forward

- **Disposable/regenerable working output** — harness source code, run logs,
  scratch/check scripts, anything a script could reproduce by running again —
  stays in `results/` (or an equivalent per-project name, e.g.
  `ab-results/`) and stays covered by the blanket ignore rules above.
- **Permanent deliverables** — final reports, appendices, anything a reader
  would open later rather than a script regenerating — live in a sibling
  **`reports/`** folder instead, at the project's top level (`<project>/reports/`,
  not nested inside `results/`). **FRIDAY is the exception:** FRIDAY `reports/`
  and local qualifications are scratch-only (gitignored here). Publish durable
  evidence in a separate archive if you keep one (for example [friday-labs](https://github.com/bstruong/friday-labs)).

A folder named `reports/` was chosen deliberately for non-FRIDAY projects: it
was never referenced by any existing ignore pattern, so introducing it
required zero new rules and zero risk to already-working projects. Nesting a
`reports/` folder *inside* `results/` was considered and rejected — that
would need a `.gitignore` negation exception per project, which is exactly
the fragile, easy-to-forget pattern that caused the original problem.

### FRIDAY Project Layout

- **`results/`**: Regenerable trial outputs, intermediate JSON metrics, and ephemeral traces (`results/runs/<run_id>/`). Fully gitignored.
- **`reports/`**: Local scratch Markdown from `bin/friday run`. Gitignored.
- **`scenarios/`**: Harness-owned evaluation batteries in this repo. Optional extra scenarios can live under another `FRIDAY_ROOT`.
- **`qualifications/`**: Local `bin/friday qualify` scratch only (`friday.qualification.v2`; directory gitignored except `.gitignore` / `.gitkeep`).

### If you're starting a new benchmark project

Put your harness code and regenerable output under `results/` (gitignored,
as before). Put final write-ups under a `reports/` folder next to it — unless
you are FRIDAY, in which case keep reports/qualifications as local scratch.

`bin/friday qualify` writes local scratch `friday.qualification.v2` when a run
meets the scenario’s gate / graded Pass@1 thresholds on **scored** shipping-band
tasks (use `--promote` to force-write a `qualified: false` record for debugging).
Pair measurement runs via `--measurement-run` for ceiling. Graded runs use
whatever OpenAI-compatible endpoint you set with `LLM_BASE_URL`.
