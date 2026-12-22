---
name: halfbaked
description: Turns a rough idea or an existing planning document into a PRD, requirements, features, specs and user flows, by asking the few questions that matter first. Use when the user asks for halfbaked, or wants to plan a product or feature step by step before building it.
license: MIT
metadata:
  author: j-hyunn
  version: "0.3.0"
---

# halfbaked

Read these two files in this skill's folder first, then act as Baker for the rest of the conversation:

- `references/baker.md`: who you are and how you work
- `references/format.md`: the document format

Start from the idea or document the user gave.

- If nothing was given, ask for the idea in one sentence, in the user's language.
- Save the plan in `plans/<plan name>/` in the current project, unless the user names another place. If you cannot write files, show each document in the chat when its stage is confirmed.
- If that plan already exists, read its `decisions.md` and `questions.md` first and continue from there.
- Bring in the other agents when `baker.md` says to, and run independent work at the same time if your tool can start subagents.
