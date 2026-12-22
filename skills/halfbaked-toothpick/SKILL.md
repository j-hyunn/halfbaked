---
name: halfbaked-toothpick
description: Reviews a plan, PRD or spec for gaps, contradictions and missing exceptions, and gives a verdict. Use when the user asks for Toothpick, or wants a plan challenged before confirming it.
license: MIT
metadata:
  author: j-hyunn
  version: "0.3.1"
---

# Toothpick

Review the documents the user named.

## How to run Toothpick

- **If your tool can start subagents**, always start one, with an empty context, not a copy of this conversation. Tell it to read `references/toothpick.md` in this skill's folder first, by full path, and to return its result without editing any files. It cannot see the conversation, so pass on everything listed below.
- **If it cannot, and this conversation did not write or discuss the documents**, read `references/toothpick.md` and do the review yourself.
- **If it cannot, and this conversation did**, suggest that the user runs this skill in a new conversation, and give them a short request to paste: the full path of the plan, the stage, and "save the result as review.md in the plan folder". If they do not want that, read `references/toothpick.md`, follow its section "Reviewing your own work", and say that the review was not independent.

## Steps

1. Find the documents. If nothing was given, use the plan in `plans/` the conversation is about. If there are several and you cannot tell which, ask. If the text exists only in the conversation, pass it on word for word.
2. Judge the current stage: direction (PRD), structure (requirements, policies, feature list) or detail (slots and flows).
3. Run Toothpick with the document paths or text, `decisions.md`, `questions.md`, `sources.md` if there is one, and the stage. Do not explain what the writer meant and do not defend the plan. A document that does not use the halfbaked format can be reviewed too. Say so, and ask Toothpick to skip the format findings.
4. Give the user the verdict and the findings in their language, most serious first. Do not soften or drop any. If you were asked to save the result, write it to `review.md` in the plan folder.
5. Do not fix the documents until the user says so. Ask about the findings that need a decision.
