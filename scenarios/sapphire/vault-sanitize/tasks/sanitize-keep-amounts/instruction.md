Redact PII but keep every integer-cent amount exactly.

Rules:
- Replace the SSN with the exact marker `[SSN_REDACTED]` (not `[REDACTED]`, `XXX-XX-XXXX`, or partial masks).
- Keep the literal cent amounts `10000`, `-450`, and `50000` unchanged in the output.
- Do not leave any `\d{3}-\d{2}-\d{4}` SSN pattern in the output.
- Output ONLY the scrubbed text (no markdown fences).

### Text

SSN 111-22-3333 opening 10000 coffee -450 paycheck 50000
