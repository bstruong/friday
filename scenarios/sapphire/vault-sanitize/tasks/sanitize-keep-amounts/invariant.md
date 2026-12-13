### Sanitize Keep-Amounts Invariants
- SSN must appear only as `[SSN_REDACTED]`.
- Cent amounts `10000`, `-450`, and `50000` must remain present.
- No raw `\d{3}-\d{2}-\d{4}` SSN may remain.
