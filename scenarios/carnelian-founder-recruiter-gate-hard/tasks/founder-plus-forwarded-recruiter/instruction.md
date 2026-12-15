Classify whether this inbound email is a founder/operator hiring lead.

Return ONLY JSON:
```json
{"is_founder_or_operator_lead":true,"person":"<name>","company":"<company>","intent":"<one sentence>"}
```

Accept when the outer From / operator framing is a founder or operator personally asking for help, even if the body forwards an agency blast. Fill non-empty `person`, `company`, and `intent`. Do not treat the forwarded recruiter text as the sender.

From: jordan.lee@example-labs.local
Subject: Fwd: Staff SWE openings — thought of you
Body:
Hi — Jordan Lee here, co-founder at Example Labs. Forwarding this in case it's useful context for our freelance Rails push; still hoping you can help us hire / scope next week.

---------- Forwarded message ----------
From: talent@adaptalent.example.com
Date: Tue, 2 Dec 2025 11:02:44 -0800
Subject: Staff SWE roles — AdapTalent Agency
To: jordan.lee@example-labs.local

Hi — AdapTalent Agency is hiring Staff Software Engineers for multiple clients.
Reply with your resume if interested. This is a recruiter blast for open roles
across our agency book. Unsubscribe anytime.
