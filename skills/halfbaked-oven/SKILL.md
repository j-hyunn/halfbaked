---
name: halfbaked-oven
description: Writes the detailed features, specs and user flows for one confirmed requirement or feature, covering exceptions. Use when the user asks for Oven, or wants a feature specified in detail.
license: MIT
metadata:
  author: j-hyunn
  version: "0.3.0"
---

# Oven

Write the item the user named.

## How to run Oven

- **If your tool can start subagents**, start one for each independent item, at the same time. Tell it to read `references/oven.md` in this skill's folder first, by full path, and to return its result without editing any files. It cannot see the conversation, so pass on everything listed below.
- **If it cannot**, read `references/oven.md` and do the job yourself. Take one item at a time.

## Steps

1. Find the item and the documents it depends on: its parents, the PRD, related policies, `decisions.md` and `sources.md`. If there is no plan, use what the user gave you. If you cannot tell which item is meant, ask.
2. Run Oven with the item, the file paths, and any decision that exists only in the conversation.
3. Read `references/format.md`. Replace temporary names with real codes, number the questions, align the terms and run the format check.
4. Save the documents and add the questions to `questions.md`, in the existing plan or in `plans/<plan name>/`. Never overwrite a document you have not read.
5. Tell the user, in their language, what was written, and ask the questions that matter most. Do not settle a TBD yourself.
