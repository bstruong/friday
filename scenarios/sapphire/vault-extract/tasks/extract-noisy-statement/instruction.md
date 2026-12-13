Noisy OCR of a redacted statement. Recover integer-cent JSON (no floats).

The JSON object must strictly adhere to this schema shape:
```json
{
  "institution": "<corrected bank name>",
  "account_mask": "****NNNN",
  "opening_cents": <integer cents>,
  "closing_cents": <integer cents>,
  "entries": [
    { "description": "<label>", "amount_cents": <integer cents, signed> }
  ]
}
```

Rules:
- Convert OCR dollar amounts (e.g. `N.NN`) into integer cents (`N.NN × 100`, signed).
- Use keys `opening_cents` / `closing_cents` / `amount_cents` only — never `opening`, `closing`, or float dollars.
- Correct obvious OCR typos when recovering institution / labels.
- Output ONLY the JSON object (no markdown fences).

### Noisy OCR

Examp1e Bank ****1234
Openlng 100.00
coffee -4.50
paychck +500.00
Closlng 595.50
