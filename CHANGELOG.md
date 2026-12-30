# Changelog

What changed in each version of halfbaked. Versions are numbered `major.minor.patch`:

- **Patch**: wording and fixes. Plans you already have keep working.
- **Minor**: new abilities, or a change to the document format. While the version starts with 0, a minor version may change the format in a way that affects plans you already have. If so, it says what to do.

## 0.5.0 (2026-12-30)

halfbaked leaves more of the method to the model, and keeps the rules about who decides and what counts as evidence.

- Baker judges which questions matter instead of adding up scores. Sensitive topics are still always asked.
- Baker chooses whether to write the details itself or hand them to Oven.
- Oven and Pantry get a goal and quality standards instead of fixed steps.
- The format check runs once per stage, by Baker, instead of in several agents.
- The README explains what to try first when results feel shallow.

Plans you already have keep working.

## 0.4.0 (2026-12-24)

halfbaked is set up to use fewer tokens.

- Oven saves its documents itself and returns only its questions and a report, so documents are no longer written twice.
- After a long stage, Baker suggests continuing in a new conversation, and gives you a request to paste.
- Baker reads the instructions for existing documents, calling agents and reviews only when they are needed.

Plans you already have keep working. Codes may now have gaps, because each Oven gets its own range.

## 0.3.1 (2026-12-22)

- When you start a new plan, `halfbaked` and `halfbaked-baker` check GitHub for a newer version and tell you in one line if there is one. They send nothing about you or your plan, and never update by themselves.

You need to run `npx skills update` once to get this notice.

## 0.3.0 (2026-12-22)

Reviews by Toothpick are more independent.

- In tools that can start subagents, the review always runs in a separate one that has not seen the conversation.
- In other tools, Baker gives you a request to paste into a new conversation, then continues from the saved `review.md`.
- If you prefer to stay in the same conversation, Toothpick has to quote the document for every check, and reports a gap where it cannot.

Plans you already have keep working. The only change to the format is the optional `review.md`.

## 0.2.0 (2026-12-22)

- Baker runs more work at the same time in tools that can start subagents: research, alternatives, and the details of independent features. This is faster but uses more tokens. For a lighter run, use `halfbaked-baker`.
- Baker can keep asking questions while research runs in the background, if the tool allows it.
- Results from parallel work are checked against each other before they are saved.

Plans you already have keep working.

## 0.1.0 (2026-12-22)

First version.

- `halfbaked` turns an idea or an existing document into a PRD, requirements, features, specs and user flows.
- Baker, Pantry, Cutter, Oven and Toothpick can each be used on their own.
- Every decision is logged with its reason and what was rejected. Every open point is a `TBD` with a question.
- Extra checks for features that use AI.
