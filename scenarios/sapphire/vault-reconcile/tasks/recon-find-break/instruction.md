Find the single wrong ledger entry.

Balance invariant (must hold after the fix):
`opening_cents + sum(entry_cents) == closing_cents`

Given:
- `opening_cents = 10000`
- `closing_cents = 59550`
- Labeled entries (0-based indexes):
  - `0`: paycheck `50000` (correct — do not change)
  - `1`: coffee `-400` (suspect merchant debit)
  - `2`: unused slot `0` (must remain `0`)
- Exactly **one** entry amount is wrong, and it is the coffee debit.

Return JSON with this exact schema:
```json
{
  "broken_index": <0-based index of the wrong entry>,
  "expected_amount_cents": <integer cents that entry should have>
}
```

Rules:
- Use integer cents only (no floats).
- Do not change opening, closing, the paycheck, or the unused slot — only report the corrected coffee amount and its index.
- The corrected coffee amount must remain a negative debit.
- Output ONLY the JSON object (no markdown fences).
