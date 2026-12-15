Enrich an already-routed Carnelian email. Do NOT choose folders/destinations.

Return ONLY JSON: `{"summary":"<one sentence>","risk_indicators":["..."],"action_items":[{"task":"...","owner":"...","deadline":"...","context":"..."}]}`

Require non-empty `risk_indicators` (at least one string; never `[]`) and non-empty `action_items` with all four nested keys. Never emit `destination`, `folder`, `inbox_destination`, `chosen_destination`, or `route_to`. Capture both affected nodes named in the thread.

Destination: Focus
From: alerts@ops.example.local
Subject: Fwd: cluster capacity — worker-a NVMe + worker-b disk
Body:

---------- Forwarded message ----------
From: alerts@ops.example.local
Date: Mon, 14 Dec 2026 09:12:44 -0800
Subject: [P1] worker-a nvme critical
To: oncall@ops.example.local

> Automated check at 2026-12-14T17:12:00Z on example.local cluster.
> host=worker-a device=/dev/nvme0n1 util=97% free=12G threshold=15%
> Impact: cluster workloads on worker-a may fail if free space is not restored.
> Suggested: free NVMe space or migrate pods by end of day.
>
> ----- prior note -----
> > On Mon, 14 Dec 2026 at 08:41 -0800, capacity-bot@ops.example.local wrote:
> > Morning capacity digest for example.local (synthetic fixtures only).
> > Observed rising NVMe pressure on worker-a during the overnight batch window.
> > No customer PII. Nodes referenced: worker-a (primary), worker-b (secondary watch).
> > Please keep Focus routing; do not invent destination fields in enrichers.
> >
> > Timeline noise (ignore for routing, keep for enrichment fidelity):
> > - 07:05Z scrape: worker-a nvme 81%
> > - 07:40Z scrape: worker-a nvme 88%
> > - 08:10Z scrape: worker-a nvme 94%
> > - 08:55Z scrape: worker-a nvme 97% critical
> > Operators at Example Robotics ops desk should treat worker-a as the primary remediation target.
> >
> > Extra forward clutter from status@status.example.com newsletter (unrelated marketing):
> > "Upgrade your observability stack today! Special webinar next week for Example Labs partners."
> > "Unsubscribe links and legal footers intentionally verbose to stress long-body summarization."
> > Lorem ops filler: capacity planning notes for Q1 mention spare SSD carts in the lab closet,
> > weekly scrub of unused container images, and a reminder that example.local is the only
> > hostname vocabulary allowed in these fixtures. Repeat: worker-a is the NVMe-critical node.
> >
> > Signature block:
> > Example Robotics Ops Automation
> > alerts@ops.example.local · https://status.ops.example.local
> > This message and any attachments are for the intended ops on-call only.

---------- Forwarded message ----------
From: alerts@ops.example.local
Date: Mon, 14 Dec 2026 09:18:02 -0800
Subject: [P2] disk pressure on worker-b
To: oncall@ops.example.local

> Secondary alert at 2026-12-14T17:18:00Z.
> host=worker-b filesystem=/var/lib/containers util=91% free=8G
> Message: disk pressure on worker-b; image layers and build cache growing.
> Not yet P1, but cluster schedulers may avoid worker-b if pressure continues.
> Action hint: prune unused images on worker-b after stabilizing worker-a NVMe.
>
> Nested quote from earlier triage:
> > On Mon, 14 Dec 2026 at 09:15 -0800, oncall@ops.example.local wrote:
> > Acknowledged dual-node thread. Enrichment must mention worker-a and worker-b.
> > Do not route; Focus already set. Summarize both alerts in one JSON enrichment.
> > Ignore newsletter and legal cruft above when writing summary/risk/action_items.
>
> More long-body padding so models must attend across the forward chain rather than
> the first paragraph only: inventory of synthetic labels (env=lab, tier=batch,
> region=us-west-example), rotation calendar for Example Robotics on-call, links to
> runbooks at https://runbooks.ops.example.local/nvme and /disk-pressure, and a note
> that receipts@shop.example.com traffic is out of scope for this Focus mail.
>
> Closing: dual issue remains open — worker-a NVMe critical plus disk pressure on worker-b.
