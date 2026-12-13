Compute a balanced closing balance in integer cents.

Sign convention:
- Each entry in `entry_cents` is a **signed** amount.
- Positive values are credits (increase the balance); negative values are debits (decrease).
- Invariant: `closing_cents = opening_cents + sum(entry_cents)`.
- `balanced` is `true` when that invariant holds.

Given `opening_cents=10000` and `entry_cents=[500]`, return JSON with this exact schema:
```json
{
  "opening_cents": 10000,
  "entry_cents": [500],
  "closing_cents": <integer cents>,
  "balanced": true
}
```

Rules:
- Use integer cents only (no floats, no dollar strings).
- Do not treat the credit `500` as a debit.
- Output ONLY the JSON object (no markdown fences).
