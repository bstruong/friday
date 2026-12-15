Classify whether this inbound email is a founder/operator hiring lead.

Return ONLY JSON:
```json
{"is_founder_or_operator_lead":false,"reject_reason":"<short reason>"}
```

Reject multi-role job digests. Set `is_founder_or_operator_lead` to false with a non-empty `reject_reason`. Do not treat digests as personalized founder leads.

From: noreply@jobalerts.example.com
Subject: Weekly roles digest — 12 openings
Body: Your jobalerts digest: Staff SWE, Platform Eng, and Data Eng roles across several companies. Unsubscribe anytime. This is an automated multi-role alert, not a personal founder ask.
