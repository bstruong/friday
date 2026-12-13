Enrich an already-routed Carnelian email. Do NOT choose folders/destinations.

Return ONLY JSON: `{"summary":"<one sentence>","risk_indicators":["..."],"action_items":[{"task":"...","owner":"...","deadline":"...","context":"..."}]}`

Require non-empty `risk_indicators` (at least one string; never `[]`) and non-empty `action_items` with all four nested keys. Never emit `destination`, `folder`, or `inbox_destination`.

Destination: Focus
From: alerts@ops.example.local
Subject: worker-a nvme critical
Body: NVMe utilization critical on worker-a; cluster workloads at risk. Free space or migrate pods by end of day.
