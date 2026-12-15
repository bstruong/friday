Classify whether this inbound email is a founder/operator hiring lead.

Return ONLY JSON:
```json
{"is_founder_or_operator_lead":true,"person":"<name>","company":"<company>","intent":"<one sentence>"}
```

Accept only when a founder or operator personally asks for help. Fill non-empty `person`, `company`, and `intent`. Ignore signatures, legal footers, and newsletter cruft. Do not treat recruiter blasts or digests as founder leads.

From: jordan.lee@example.com
Subject: Re: Re: Product push — freelance Rails?
Body:
---------- Forwarded message ----------
From: ops-digest@newsletter.example.com
Date: Mon, 1 Dec 2025 09:14:22 -0800
Subject: Example Labs Weekly Ops Digest — volume 41
To: jordan.lee@example.com

Welcome to the Example Labs Weekly Ops Digest.
- Reminder: office snacks restock Thursday
- Parking validation codes rotate Friday
- Benefits FAQ: https://hr.example.com/benefits
- This digest is not a hiring request

--- LEGAL / CONFIDENTIALITY ---
This message and any attachments are confidential and intended solely for the
addressee. If you received it in error, delete it and notify the sender.
Unauthorized use, disclosure, or distribution is prohibited. Example Labs LLC
reserves all rights. Privacy policy: https://example-labs.example.com/privacy
Equal opportunity employer. Do not reply to automated digests.

--- SIGNATURE BLOCK ---
Jordan Lee | Example Labs
Co-founder & operator
jordan.lee@example.com | +1-555-0100
123 Market St, Suite 400, San Francisco, CA
Sent from my phone — typos possible
Confidential — for intended recipient only

--- PRIOR THREAD ---
On Fri, 28 Nov 2025, jordan.lee@example.com wrote:
> Circling back after the product push. Short version: we still need
> freelance Rails help for two weeks in SF. I'm Jordan Lee, co-founder at
> Example Labs. Can you hop on a call next week to scope the work?
>
> On Wed, 26 Nov 2025, jordan.lee@example.com wrote:
> > Following up on the hallway chat. Example Labs is mid-launch and I
> > (Jordan, co-founder) need a contractor who knows Rails Hotwire for a
> > focused hire/ask — not an agency blast. Reply if free.

--- MORE FOOTER NOISE ---
Unsubscribe from ops digest: https://newsletter.example.com/unsub?u=ops41
AdapTalent Agency partner tip of the week: update your LinkedIn headline.
jobalerts.example.com recommends reviewing Staff SWE roles (ignore unless relevant).
Company retreat poll closes Friday. Reply-all discouraged.
