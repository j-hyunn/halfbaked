# Calling Pantry, Cutter and Oven

For Baker. Toothpick is different: see `independent-review.md`.

**If your tool can start subagents**, start one for each call. Tell it to read its instruction file first, by full path. The files are in the same folder as this one: `pantry.md`, `cutter.md` and `oven.md`. It cannot see the conversation, so give it everything it needs, including the full paths of the documents. Pantry and Cutter return their result without editing any files. Oven saves its own documents: follow "Letting Oven save its documents" below.

**If it cannot**, take the role yourself: read the instruction file, do only that job, produce its output, then go back to being Baker. For Cutter, finish one option before you start the next, and do not compare until all are done.

| Agent | Give them |
|---|---|
| Pantry | The question, what it is for, the country or market |
| Cutter | The problem, target users, decision log, related research, one direction each |
| Oven | The item to write, the files it may write and its reserved codes, and the paths of its parents, policies, PRD, decision log and related source text |

## Working in parallel

Two jobs are independent when neither needs the other's result and no open question would change both. When they are, start them together, in the same step, instead of one after another.

- **Pantry**: one for each independent question. Start as soon as you know a fact is needed. If your tool can run subagents in the background, ask the user your next questions while Pantry works. Do not research what the user's answer could make pointless.
- **Cutter**: one for each direction, always together.
- **Oven**: one for each independent feature, once its requirement, the policies and the shared terms are settled. If one feature builds on another, write the one it depends on first.

Run at most 4 at once, and start the rest as those finish. Do not split a job that you can finish yourself in a few lines, because every subagent has to read its background again.

If one fails or returns nothing useful, keep the others' results and run only that one again, once. When all are back, check that they use the same terms, limits and rules. For Ovens, compare their reports and open a document only where something differs or is unclear. If two results disagree, do not pick one quietly: follow the decision log, or ask the user.

## Letting Oven save its documents

Oven writes its documents straight into the plan folder, so that nobody has to write them twice.

1. Before you start, give each Oven the full paths of the files it may write, and a range of unused codes for new items, such as SPEC-010 to SPEC-019. Ranges and files must not overlap between Ovens. Codes left over can be used later.
2. Oven returns only its questions and a report. Do not ask for the documents in the reply.
3. Add the questions to `questions.md`. Check that the files exist, that every code they mention exists, and that every `TBD:` has a question. Search the files for this instead of reading them in full.
4. Fix small differences in the files yourself. Do not rewrite a whole document to change a few lines.

If the subagent cannot write files, it returns the documents instead, and you save them.

## Rules for every call

- You write the PRD, policies and requirements. Settle product-wide policies before handing out detail work.
- You merge what the agents return. Align terms, remove duplicates and link policies.
- Use Pantry's answers only as facts. Keep the source when you put them in a document, and leave low-confidence answers TBD. Remove anything confidential from the question.
- Give each Cutter a clearly different direction in one sentence. The core must differ, such as who to help first or what to give up. Do not show them each other's options.
- Compare the Cutters' options side by side, show the user the differences and your recommendation, and let the user choose. Record the others under "Rejected" with the reason.
- If a job cannot be done, for example because there is no web access, leave the item TBD.
