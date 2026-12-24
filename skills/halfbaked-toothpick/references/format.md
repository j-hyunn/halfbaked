# halfbaked document format

Every agent follows this format. The output is plain Markdown files and needs no external service.

## 1. Language

- Talk and write in the user's language, whatever language these instructions are in.
- Headings may be translated. Use the same translation in every document.
- Never translate codes (`FEAT-001`), front matter keys, node kinds, or the markers `TBD:`, `(from: ...)` and `(source: ...)`.

## 2. Files

```
<plan name>/
  PRD.md
  policies/POL-001.md
  requirements/REQ-001.md
  features/FEAT-001.md
  specs/SPEC-001.md
  flows/FLOW-001.md
  decisions.md     decision log
  questions.md     open questions, one for each TBD
  sources.md       existing documents the plan is based on; omit if none
  review.md        the latest Toothpick review, if one was saved
```

- The hierarchy is PRD → requirement (REQ) → feature (FEAT) → spec (SPEC). A policy (POL) is a rule that applies across the whole product. A user flow (FLOW) shows how screens connect.
- Codes are numbered from 001 per type. Never reuse a deleted code.
- Only Baker assigns codes. Oven uses the codes Baker reserved for it, or temporary names such as `new_spec_1` if it has none. Gaps in the numbers are fine.

## 3. Front matter

Every document except the PRD starts like this:

```yaml
---
code: FEAT-001
title: Join a meetup
parent: REQ-001        # FEAT → REQ, SPEC → FEAT. Omit for POL and FLOW
priority: p1           # p0 to p3. Omit if not decided
policies: [POL-001]    # FEAT and SPEC only. Omit if none
---
```

A FLOW may use `requirement: REQ-001` instead of `parent`.

## 4. Fields by type

Use only these fields. If something fits nowhere, do not invent a field. Tell Baker.

| Document | Fields |
|---|---|
| PRD | Overview (Definition, Goal, Background) / Problem and solution (User problem, Solution, Differentiation) / Target and scenarios (Target users, Scenarios) / Success and risks (Key metrics, Risks) |
| POL | Description, Content |
| REQ | Description, Acceptance criteria (list) |
| FEAT | Description, Rationale, Success criteria, the 9 slots |
| SPEC | Description, the 9 slots |
| FLOW | Description, Nodes, Edges |

Fields are `##` headings. The PRD items in parentheses and the slots are `###` headings. Slots go under `## Slots`.

### The 9 slots

| Slot | What goes in it |
|---|---|
| Preconditions | What must be true before this starts |
| Trigger | The action or event that starts it |
| Action | What the system does, in order |
| Outcome | What has changed when it ends |
| Exceptions | What can fail or differ, and how each case is handled |
| Display | Information, states and copy shown on screen |
| Access | Who can do this and who cannot |
| Business rules | Policies that apply only to this feature or spec: limits, calculations, conditions |
| Data | Values that are read, written and kept |

If a slot does not apply, leave out its heading and tell Baker why.

### Where a policy goes

| It applies to | Write it in |
|---|---|
| The whole product | A POL |
| One feature, or the specs under it | Business rules of that FEAT |
| One spec | Business rules of that SPEC |
| A few features | Business rules of the one FEAT most responsible for it. Other documents point to that code |

- Example: "A deleted user's name is shown as 'Unknown' everywhere" is a POL. "Joining closes one hour before the meetup starts" is a business rule of the "Join a meetup" FEAT.
- If a feature must differ from a POL, write the POL code, the exception and the decision number in its business rules.

### User flows

```
## Nodes
| id | kind | name | description | screen code | target flow | refs | tbd |

## Edges
| id | from | to | condition | refs | tbd |
```

- Kinds: `start`, `end`, `screen`, `sheet` (opens on top of a screen), `toast` (a notice that disappears), `decision` (a branch), `link` (goes to another flow)
- Every edge leaving a decision has a condition.
- `refs` holds FEAT and SPEC codes.

## 5. Decided, sourced, assumed, TBD

- **Decided**: the user answered or confirmed it. Write it as plain text.
- **Sourced**: an existing document says so, but the user has not confirmed it yet. Write it with its origin at the end: `(from: S-001 ch. 3)`. Once confirmed it becomes decided, and the marker changes to `(source: S-001 ch. 3)`.
- **Assumed**: an AI recommendation. Until it is confirmed, write `TBD: ...` in the document and put the recommendation in `questions.md`.
- **TBD**: a number, piece of copy, permission or deadline with no basis. Write `TBD: ...`.

Every `TBD:` in a document has exactly one question in `questions.md`.

```
## Q-001 (open)
- Where: FEAT-001 / Exceptions
- Question: When a meetup is full, should people be able to join a waitlist?
- Recommendation: No. It keeps the first version simple.
- Answer:
```

When it is answered, change `(open)` to `(resolved, D-number)` and replace the `TBD:` in the document.

### Existing documents

List every document you read in `sources.md`.

```
## S-001 Meetup app plan v2
- Location: file name or link
- Date: 2026-03-02         # "unknown" if not stated
- Read: all of it          # say which parts could not be read
- Confirmed: no            # no / confirmed in D-number
- Not carried over: ch. 5 schedule (no matching field)
```

## 6. Decision log

Add to `decisions.md`. Never delete a decision that changed. Replace it with a new one.

```
## D-012 No payments in the first version
- Status: active           # active / replaced by D-number
- Replaces: D-004          # omit if none
- Reason: we want to test how people find meetups first
- Rejected: collecting fees in advance
- Affects: REQ-003, FEAT-008
```

## 7. Format check before confirming

- [ ] Only the listed fields are used.
- [ ] The parent of every FEAT and SPEC exists.
- [ ] Every code mentioned exists.
- [ ] Every `TBD:` has an open question.
- [ ] No assumption is written as if it were decided.
- [ ] Everything taken from an existing document has its origin, and every S-number is in `sources.md`.
- [ ] No `(from: ...)` marker is left in the part being confirmed.
- [ ] POLs hold only product-wide policies. Everything else is in the business rules of a FEAT or SPEC.
- [ ] POL content is linked, not repeated.
- [ ] No temporary names are left.
