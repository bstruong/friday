# Cursor rules usage — FRIDAY code review

Two free layers: CI deterministic gates (`.github/workflows/review.yml`) + Composer Shrek (`.cursor/rules/code-review.mdc`). No paid APIs, API keys, or hosted AI review.

Verdict: **`APPROVED`** or **`FLAGGED`**. `APPROVED` + green CI may merge; `FLAGGED`/errors escalate.

## 1. Automated gates (CI)

On each PR, `Review` runs `./scripts/check-diff-size.sh` vs the PR base (hard **150 LOC**; override only with `large-change-approved`), `./scripts/agent_review.sh` (no network/LLM), and one sticky comment (`<!-- friday-shrek-review -->`) with `Verdict: APPROVED` or `Verdict: FLAGGED`. Default `GITHUB_TOKEN` only. Hosted `ubuntu-latest` runners. Trigger: `pull_request` (not `pull_request_target`).

```bash
DIFF_BASE=origin/main ./scripts/check-diff-size.sh
./scripts/agent_review.sh
```

Then Composer on `@code-review.mdc` + `@git diff origin/main...HEAD`.

## 2. Manual / Cursor layer (checks 1–5)

Attach `@git diff main..HEAD`, `@code-review.mdc`, and one-sentence PR intent. Checks 1–5 sit on top of CI.

Optional (not a dependency): a local OpenAI-compatible endpoint — never wire paid cloud LLM review into Actions.

## Notes

- Clean → `APPROVED` + 1–2 residual-risk bullets; else `FLAGGED` + issues only.
- Prefer small PRs; oversized diffs fail the size gate until split or labeled.
- Synthetic fixtures only; graders stay deterministic and must never be loosened.
