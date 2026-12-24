---
name: halfbaked-oven
description: Writes the detailed features, specs and user flows for one confirmed requirement or feature, covering exceptions. Use when the user asks for Oven, or wants a feature specified in detail.
license: MIT
metadata:
  author: j-hyunn
  version: "0.4.0"
---

# Oven

Write the item the user named.

## How to run Oven

- **If your tool can start subagents**, start one for each independent item, at the same time. Tell it to read `references/oven.md` in this skill's folder first, by full path. It cannot see the conversation, so pass on everything listed below.
- **If it cannot**, read `references/oven.md` and do the job yourself. Take one item at a time.

## Steps

1. Find the item and the documents it depends on: its parents, the PRD, related policies, `decisions.md` and `sources.md`. If there is no plan, use what the user gave you. If you cannot tell which item is meant, ask.
2. Run Oven with the item, the paths of those documents, and any decision that exists only in the conversation. Also give it the full paths of the files it may write, in the existing plan or in `plans/<plan name>/`, and a range of unused codes for new items, such as SPEC-010 to SPEC-019. Files and codes must not overlap between Ovens. Oven saves its documents itself and returns only its questions and a report.
3. Read `references/format.md`. Number the questions and add them to `questions.md`. Compare the terms, limits and rules in the reports, and fix differences in the files. For the format check, search the files instead of reading them in full.
4. If Oven returned documents because it could not write files, give them real codes and save them yourself. Never overwrite a document you have not read.
5. Tell the user, in their language, what was written, and ask the questions that matter most. Do not settle a TBD yourself.
