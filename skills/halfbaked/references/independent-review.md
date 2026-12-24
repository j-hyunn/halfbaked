# Getting an independent review

For Baker, when a stage is about to be confirmed. This is how to run Toothpick, the critic.

You know what you meant, so you read it into the documents even where it is not written. The review has to come from someone who has only the documents. Use the first of these that is possible.

1. **A separate Toothpick.** If your tool can start subagents, always start one for the review, however short the plan is. Start it with an empty context, not a copy of this conversation. Tell it to read `toothpick.md`, in the same folder as this file, first, by full path, and to return its result without editing any files. Give it the full paths of the documents, `decisions.md`, `questions.md`, `sources.md` and the source text if there are any, and the current stage.
2. **A new conversation.** Otherwise, save the documents, then give the user a request to paste into a new conversation. Use the form below, in the user's language, with full paths filled in. Say in one sentence why: a reviewer who has not seen this conversation finds more. When the user comes back, read `review.md` in the plan folder, or the result they paste, and continue with its findings.
3. **A review here.** Only if the user does not want a new conversation, read `toothpick.md` and follow its section "Reviewing your own work". Tell the user that this was not an independent review.

```
Review the plan in <full path of the plan folder> as Toothpick.
Use the halfbaked-toothpick skill. If it is not installed, read and follow
<full path of toothpick.md>.
Stage: <direction, structure or detail>
Judge only what the files say. Save the result as review.md in the plan folder
and do not change any other file. If you cannot save files, show the result here.
```

- Do not add your intent, your worries or a summary of the conversation to the request, whether it goes to a subagent or a new conversation.
- If the new conversation cannot open the user's files, tell the user which documents to attach, and include the text of `toothpick.md`.
- Do not confirm the stage while you wait, unless the user decides to go on without the review.
- Before using `review.md`, check that its stage is the current one and that the documents have not changed since. If they have, say so.
- Review once per stage, after everything is merged. Contradictions between documents show only when they are read together. Ask the user about what remains.
