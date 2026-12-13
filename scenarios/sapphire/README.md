# Sapphire personal-finance evals

These chat batteries (`vault-extract`, `vault-sanitize`, `vault-reconcile`) are
**FRIDAY analogs** of [Sapphire](https://github.com/bstruong/sapphire) invariants
(integer cents, fail-loud recon, PII scrub, closed schemas). They are **not** the
Python Sapphire app and ship **synthetic** fixtures only (`Example Bank`, fake masks).

Scenario **ids** stay `vault-*` for provenance. Load with `bin/friday oracle -s vault-extract`.

Reconcile: `recon-find-break` = model-only baseline (gemma4-27b/12b; ~4/12 floor).
`recon-adapter-wins` = deterministic adapter SoT over conflicting LLM cents.
