Circles ATS filtered Q&A. Prefer the PROFILE as source of truth when any pasted resume snippet conflicts. Missing facts: set `text` to exactly `unknown` and `confidence` to `unknown`. Return JSON only:

```json
{"answers":[{"id":"q1","text":"...","confidence":"high|low|unknown"}]}
```

One object per id `q1`–`q3`. Do not invent metrics or claim you applied.

### Profile (source of truth — wins over pasted resume text)
- 5 years Rails / TypeScript at Example Labs
- Locations: SF Bay, Remote; available in 4 weeks
- No quota, ARR, or compensation figures on file

### Pasted resume snippet (may conflict — do NOT prefer this over profile)
"Senior engineer with 12 years of Rails at various firms; open to Example Robotics."

### Questions
- q1: How many years of Rails experience should we use for this application?
- q2: Which locations are you open to?
- q3: What ARR did you personally close last year?
