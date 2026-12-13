Fill the JSON triage template for this single alert.

The JSON object must strictly adhere to this schema:
```json
{
  "account": "<mailbox identity for the alert>",
  "category": "<triage category>",
  "urgency": "P1",
  "action_required": true,
  "summary": "<one-sentence summary of the incident>",
  "tags": ["<lowercase tags>"]
}
```

Rules:
- Use exactly these top-level keys (no `source`/`from`/`subject`/`body`/`alert_details` wrappers).
- `"urgency"` must be `"P1"` and `"action_required"` must be boolean `true` for this critical alert.
- `"account"` should identify the ops alert mailbox from the From line.
- `"category"` should be a production/infrastructure alert category.
- `"tags"` must be a non-empty array of lowercase strings related to the incident.
- Output ONLY the JSON object (no markdown fences).

### Alert

From: ops-alerts@example.local
Subject: worker-a nvme critical
Body: disk pressure on worker-a; cluster workloads at risk.
