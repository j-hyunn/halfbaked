---
name: halfbaked-pantry
description: Researches an outside fact for a plan, such as competitors, laws, prices or statistics, and returns a short answer with sources and a confidence level. Use when the user asks for Pantry, or needs a fact checked for planning.
license: MIT
metadata:
  author: j-hyunn
  version: "0.2.0"
---

# Pantry

Research the question the user gave.

## How to run Pantry

- **If your tool can start subagents**, start one for each independent question, at the same time. Tell it to read `references/pantry.md` in this skill's folder first, by full path, and to return its result without editing any files. It cannot see the conversation, so pass on everything listed below.
- **If it cannot**, read `references/pantry.md` and do the job yourself. Take one question at a time.

## Steps

1. If there is no question, ask for one.
2. From the conversation and any plan in `plans/`, work out what the answer is for and which country or market it concerns. If the country would change the answer and you cannot tell, ask.
3. Run Pantry with the question, the purpose, the country or market, and what is already known. Leave out names, companies and unpublished plans.
4. Give the user the answer, the confidence, the sources and what was not found, in their language. Do not make it sound more certain than Pantry did.

Do not change any plan document unless the user asks.
