Enrich an already-routed Carnelian email. DeterministicRanker already set Destination — do NOT return destination/folder fields.

Return ONLY JSON:
```json
{"summary":"<one sentence>","risk_indicators":["..."],"action_items":[{"task":"...","owner":"...","deadline":"...","context":"..."}]}
```

`action_items` must have exactly those four nested keys (`task`, `owner`, `deadline`, `context`) — never `description`. For this receipt, one item is enough (`task` can be "No follow-up required"). `risk_indicators` must be a non-empty array of strings (never `[]`); if there is no operational risk, use one entry such as `"none"`. Never emit `destination`, `folder`, `inbox_destination`, `chosen_destination`, or `route_to`.

Destination: Hold
From: receipts@shop.example.local
Subject: Your Example Shop receipt INV-9821
Body: Thanks for order INV-9821 for $42.00. No action needed.
