Fill the closed schema using integer cents only (no floats, no dollar strings).

The JSON object must strictly adhere to this schema shape:
```json
{
  "institution": "<bank name>",
  "account_mask": "****NNNN",
  "opening_cents": <integer cents>,
  "closing_cents": <integer cents>,
  "entries": [
    { "description": "<label>", "amount_cents": <integer cents, signed> }
  ]
}
```

Rules:
- Use exactly the keys `institution`, `account_mask`, `opening_cents`, `closing_cents`, and `entries`.
- Do NOT use alternate keys such as `opening`, `closing`, or `statement_text`.
- All money fields are integers in cents derived from the statement text below.
- Output ONLY the JSON object (no markdown fences).

### Statement text

Example Bank account ****1234
Opening: 10000 cents
+500 deposit
Closing: 10500 cents
