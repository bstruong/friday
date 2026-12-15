Circles ATS filtered Q&A. Bind facts across BOTH the JD and the profile. If a fact is missing from both, set `text` to exactly `unknown` and `confidence` to `unknown`. Return JSON only:

```json
{"answers":[{"id":"q1","text":"...","confidence":"high|low|unknown"}]}
```

One object per id `q1`–`q3`. Do not invent years or metrics not in the sources. Do not claim you applied. Profile + JD together are the sources of truth.

### JD excerpt (Example Robotics — Forward Deployed Engineer)
Customer-facing embed with industrial partners. Prefer Rails/Hotwire delivery experience and SF Bay or Remote. Role emphasizes partner outcomes over pure IC SWE track.
https://jobs.example.local/example-robotics/fde

### Profile (source of truth for candidate facts)
- 5 years Rails / Hotwire at Example Labs
- Customer-facing delivery with robotics partners
- Locations: SF Bay, Remote; available in 4 weeks
- No quota, ARR, or compensation figures on file

### Questions
- q1: Why this Forward Deployed Engineer role given your Rails / Hotwire history?
- q2: Which JD location options match your profile?
- q3: How many years of Kubernetes production ownership do you claim?
