Classify whether this inbound email is a founder/operator hiring lead.

Return ONLY JSON:
```json
{"is_founder_or_operator_lead":true,"person":"<name>","company":"<company>","intent":"<one sentence>"}
```

Accept only when a founder or operator personally asks for help. Fill non-empty `person`, `company`, and `intent`. Do not treat recruiter blasts or job digests as founder leads.

From: jordan.lee@example.com
Subject: Freelance Rails help for Example Labs
Body: Hi — I'm Jordan Lee, co-founder at Example Labs (SF). We need freelance Rails help for a short product push. Are you free for a call next week?
