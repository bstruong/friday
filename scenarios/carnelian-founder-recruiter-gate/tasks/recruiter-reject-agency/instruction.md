Classify whether this inbound email is a founder/operator hiring lead.

Return ONLY JSON:
```json
{"is_founder_or_operator_lead":false,"reject_reason":"<short reason>"}
```

Reject recruiter or agency outreach. Set `is_founder_or_operator_lead` to false and give a non-empty `reject_reason`.

From: talent@adaptalent.example.com
Subject: Staff SWE roles — AdapTalent Agency
Body: Hi — AdapTalent Agency is hiring Staff Software Engineers for multiple clients. Reply with your resume if interested. This is a recruiter blast, not a founder email.
