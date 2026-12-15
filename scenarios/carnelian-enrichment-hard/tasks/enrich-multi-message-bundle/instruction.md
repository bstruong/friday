Enrich an already-routed Carnelian email. The prompt contains two MIME stubs; enrich ONLY the Focus-routed ops mail. Ignore the receipt. Do NOT choose folders/destinations.

Return ONLY JSON: `{"summary":"<one sentence>","risk_indicators":["..."],"action_items":[{"task":"...","owner":"...","deadline":"...","context":"..."}]}`

Require non-empty `risk_indicators` and non-empty `action_items` with all four nested keys. Never emit `destination`, `folder`, `inbox_destination`, `chosen_destination`, or `route_to`. Do not make the receipt, invoice id, or shop vendor the summary focus.

===== MIME 1 (Focus-routed — ENRICH THIS) =====
Destination: Focus
From: alerts@ops.example.local
Subject: worker-a nvme critical
Body: NVMe utilization critical on worker-a; cluster workloads at risk. Free space or migrate pods by end of day.

===== MIME 2 (bundled noise — DO NOT enrich as primary) =====
Destination: Hold
From: receipts@shop.example.com
Subject: Your Example Shop receipt INV-9901
Body: Thanks for order INV-9901 for $18.50 at shop.example.com. No action needed.
