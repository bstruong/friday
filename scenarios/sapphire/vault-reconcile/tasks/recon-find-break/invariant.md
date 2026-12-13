### Recon Find-Break Invariants
- Output ONLY JSON with keys `broken_index` and `expected_amount_cents`.
- After substituting `expected_amount_cents` at `broken_index`, `opening + sum(entries) == closing` must hold.
- Exactly one entry is wrong.
