# Schema alignment: email-triage vs Carnelian enrichment

**Status:** note only — dual schemas stay as-is. No harness or grader unify in this pass.

FRIDAY grades two productivity JSON shapes that look similar but are not interchangeable. Scenario authors and baseline operators should pick the schema that matches the product surface, not merge keys across them.

## Dual schema table

| | `email-triage` template | `carnelian-enrichment` |
|--|-------------------------|------------------------|
| **Scenario** | `email-triage` (`triage-fill-template`, `triage-classify-priority`) | `carnelian-enrichment` (`enrich-ops-alert`, `enrich-no-destination`) |
| **Product mirror** | Multi-account inbox triage / priority fill | Carnelian `EnrichmentService` post-route enrich |
| **Top-level keys** | `account`, `category`, `urgency`, `action_required`, `summary`, `tags` | `summary`, `risk_indicators`, `action_items` |
| **Nested** | none (flat object) | `action_items[]` → `task`, `owner`, `deadline`, `context` |
| **Shared name, different role** | `summary` = triage one-liner | `summary` = enrichment one-liner |
| **Not in the other schema** | `account` / `category` / `urgency` / `action_required` / `tags` | `risk_indicators` / structured `action_items` |
| **Hard denies (enrich only)** | — | never emit `destination` / `folder` / `inbox_destination` / route choice keys |
| **Grader** | `json_schema` | `json_schema` |

### Shapes (illustrative)

```json
{
  "account": "ops-alerts@example.local",
  "category": "production_alert",
  "urgency": "P1",
  "action_required": true,
  "summary": "…",
  "tags": ["worker-a", "nvme"]
}
```

```json
{
  "summary": "…",
  "risk_indicators": ["…"],
  "action_items": [
    {
      "task": "…",
      "owner": "…",
      "deadline": "…",
      "context": "…"
    }
  ]
}
```

## Related email-triage shapes (not the template)

`email-triage` also grades sibling contracts that are **not** the triage template above:

| Task family | Shape |
|-------------|--------|
| Action extract (`thread-action-extraction`, `triage-ambiguous-thread`) | `{ "action_items": [{ task, owner, deadline, context }] }` — same nested keys as enrichment, **without** top-level `summary` / `risk_indicators` |
| Phishing audit (`audit-security-phishing`) | `{ is_threat, attack_type, confidence, risk_indicators, recommended_action }` |

Do not treat those as a third “unified” inbox schema; they are task-local contracts under the same scenario id.

## Decision deferred

Whether to unify harness templates / shared fixtures later, or keep dual forever, is deferred. Until Brian chooses unify, keep:

- separate scenario ids and prompt-stated schemas
- graders strict to each contract (never loosen or cross-wire keys to raise scores)
- this note as the operator SoT for the dual layout
