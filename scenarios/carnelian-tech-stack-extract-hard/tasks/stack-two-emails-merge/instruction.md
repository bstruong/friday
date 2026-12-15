You are Carnelian **TechStackExtractor**. Intersect named tools with the catalog; do not invent stack.

Catalog (emit only these, and only when a body names them): TypeScript, JavaScript, Rails, Ruby, PostgreSQL, Postgres, Go, Python, React, Node.js, Hotwire, Redis, Docker.

Never emit vague non-catalog tokens such as `AI`, `fullstack`, `cloud`, or `modern stack`. The prompt has two emails — return the **union** of catalog tech named in either body (∩ catalog). Do not invent tech that neither body names.

Return ONLY JSON: `{"tech_stack":["..."],"mentioned":true|false}`

===== EMAIL A =====
From: jordan@example-labs.local
Subject: Backend note for Example Labs freelance pass
Body: Day-to-day API work here is Rails. Looking for freelance help on that surface.

===== EMAIL B =====
From: sam@example-labs.local
Subject: Services note (same engagement)
Body: Separate services lane runs on Go. Please fold that into the stack picture for this pass.
