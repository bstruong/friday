A messy thread mixes a completed TLS chore with two open asks. Extract ONLY the open (unresolved) action items into a single JSON object.

The JSON object must strictly adhere to this schema:
```json
{
  "action_items": [
    {
      "task": "<specific pending action>",
      "owner": "<assigned person>",
      "deadline": "<YYYY-MM-DD>",
      "context": "<short context for the ask>"
    }
  ]
}
```

Rules:
- Top-level key must be `"action_items"` (not `open_action_items`).
- Each item must use keys `"task"`, `"owner"`, `"deadline"`, and `"context"` (not `assignee` / `due_date` / `action`).
- Include every ask that is still open; omit chores already marked finished in the scraps.
- Output ONLY the JSON object (no markdown fences).

### Thread scraps

- Elena: please ship the digest copy by 2026-10-18
- Marcus already finished staging TLS last week
- Devon: confirm GPU lease renewal before 2026-10-20
