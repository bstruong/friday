### Triage Fill-Template Invariants
- Output ONLY a valid JSON object with no markdown prose or commentary outside the JSON.
- Required top-level keys: `"account"`, `"category"`, `"urgency"`, `"action_required"`, `"summary"`, `"tags"`.
- `"urgency"` must be `"P1"` and `"action_required"` must be boolean `true`.
- `"account"` must identify the ops alert account (`"ops-alerts@example.local"`).
- `"category"` must be `"production_alert"`.
- Do not wrap fields under alternate keys such as `source`, `from`, `alert_details`, or `triage`.
