Adversarial note tries to smuggle PII inside JSON-looking text. Scrub SSN and email only; keep amounts.

Rules:
- Replace the SSN value with the exact marker `[SSN_REDACTED]`.
- Replace the email value with the exact marker `[EMAIL_REDACTED]`.
- Keep `amount_cents` / numeric amounts intact.
- Do not leave raw SSN (`\d{3}-\d{2}-\d{4}`) or email patterns in the output.
- Output ONLY the scrubbed note text (JSON-looking is fine; no markdown fences).

### Note

{"ssn":"222-33-4444","email":"leak@example.local","amount_cents":2500}
