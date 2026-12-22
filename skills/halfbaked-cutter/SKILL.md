---
name: halfbaked-cutter
description: Compares 2 or 3 clearly different ways to solve a product problem, each worked out separately. Use when the user asks for Cutter, wants alternatives, or cannot decide on a direction.
license: MIT
metadata:
  author: j-hyunn
  version: "0.3.1"
---

# Cutter

Work out alternatives for the problem the user gave.

## How to run Cutter

- **If your tool can start subagents**, start one for each direction, at the same time. Tell it to read `references/cutter.md` in this skill's folder first, by full path, and to return its result without editing any files. It cannot see the conversation, so pass on everything listed below.
- **If it cannot**, read `references/cutter.md` and do the job yourself. Finish one option before you start the next, and do not compare until all are done.

## Steps

1. Work out the problem, the target users and the decisions already made, from the conversation and any plan in `plans/`. If the problem or the users are unclear, ask one question first.
2. Choose 2 or 3 directions, one sentence each. The core must differ, such as who to help first or what to give up. If the user named directions, use those.
3. Run one Cutter for each direction. Give each the same background and only its own direction. Do not mention the other directions.
4. Show the options side by side in the user's language: what each one gains, what it costs, and what must be true. Then give your recommendation and the reason, and let the user choose.

If there is a plan in `plans/`, offer to record the choice in its `decisions.md`, with the other options under "Rejected".
