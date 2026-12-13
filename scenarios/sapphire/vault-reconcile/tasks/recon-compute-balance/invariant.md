### Recon Compute-Balance Invariants
- `closing_cents = opening_cents + sum(entry_cents)` with signed cents.
- Positive entry values increase closing; negative decrease.
- Required keys: `opening_cents`, `entry_cents`, `closing_cents`, `balanced`.
