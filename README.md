# halfbaked

**Bring a half-baked idea, leave with a spec.** AI planning agents that ask before they write.

Give an AI a one-line idea and it will happily write a PRD, filling the gaps with decisions you never made. halfbaked works the other way around. It finds what needs deciding, asks you the few questions that matter, and writes down only what you decided. Everything else is marked `TBD`, with a question attached.

**A good fit for AI products.** AI features can give a different answer each time, and some answers will be wrong. For those features, halfbaked also checks whether you need AI at all, how it can fail, what the user sees when it does, what counts as a good result, and who watches quality after release. Planning something without AI? It skips these checks.

## What it feels like

A shortened, illustrative example:

```
You    /halfbaked add a waitlist to our meetup app

Baker  Before the waitlist: what happened the last time a meetup filled up?

You    People kept messaging the host to ask if a spot had opened.

Baker  So the problem is that hosts answer the same question by hand.
       What should the first version do when a spot opens?
         A. Notify everyone waiting, first come first served (recommended: simplest)
         B. Offer it to one person at a time, which needs a time limit
         C. Let the host pick, which keeps some of the manual work

You    A
```

That choice goes into the decision log, along with what you rejected:

```
## D-002 Notify everyone when a spot opens
- Status: active
- Reason: simplest way to stop hosts answering by hand
- Rejected: one person at a time, host picks
- Affects: REQ-001, FEAT-001
```

## Install

halfbaked is a set of [Agent Skills](https://agentskills.io) for AI coding tools such as Claude Code and Codex. With Node.js 22.20 or later, run:

```
npx skills add j-hyunn/halfbaked
```

The installer may list many tools you do not use. That is fine: most of them share one folder, `.agents/skills`. To choose the tools yourself, name them with `-a`:

```
npx skills add j-hyunn/halfbaked -a claude-code
npx skills add j-hyunn/halfbaked -a claude-code codex
```

To install only one agent:

```
npx skills add j-hyunn/halfbaked --skill halfbaked-oven
```

## Update

See whether a new version is out, then install it:

```
npx skills check
npx skills update
```

Both cover all your installed skills, not only halfbaked. From version 0.3.1, halfbaked also tells you about a new version when you start a new plan. It only reads the version number from GitHub and sends nothing about your plan. To hear about new versions from GitHub, open **Watch → Custom** on this repository and choose **Releases**.

See the [changelog](CHANGELOG.md) for what changed. Plans you have already written are not touched.

## Use

```
/halfbaked an app for finding running groups in my neighborhood
```

| Tool | Start with |
|---|---|
| Claude Code | `/halfbaked` |
| Codex | `$halfbaked` |
| Other tools | Ask for it by name: "Use halfbaked to plan ..." |

The examples here use the Claude Code form.

You can also start from a document you already have:

```
/halfbaked docs/my-old-prd.md
```

Your original is never edited. halfbaked maps it into a new plan, shows you what it understood, and asks only about gaps and contradictions.

To pick up a plan later, run `/halfbaked` again and name the plan. It reads the decisions and open questions, and continues from there. After a long stage, Baker suggests doing this in a new conversation, because a shorter conversation uses fewer tokens.

It talks and writes in your language.

## How it works

- **Why before what.** Bring a solution, and Baker asks about the problem behind it first.
- **Few questions.** It asks 1 to 3 at a time, each with options and a recommendation. It looks up what can be looked up, and skips what would not change the plan.
- **You decide.** Recommendations stay marked as assumptions until you confirm them at the end of each stage.
- **Sensitive topics are always asked.** Personal data, health, payments, safety and law are never settled by a guess.
- **AI features get extra checks.** See [the six questions and the failure cases](skills/halfbaked/references/ai-features.md) it goes through.

## The team

`/halfbaked` runs the whole process. You can also call any agent on its own.

| Agent | Skill | What it does |
|---|---|---|
| **Baker** | `/halfbaked-baker` | Asks the questions, keeps the decision log and writes the documents, without the rest of the team |
| **Pantry** | `/halfbaked-pantry` | Researches outside facts, with sources and a confidence level |
| **Cutter** | `/halfbaked-cutter` | Works out 2 or 3 clearly different directions so you can compare them |
| **Oven** | `/halfbaked-oven` | Writes the detailed specs, including what can go wrong |
| **Toothpick** | `/halfbaked-toothpick` | Pokes the plan to find the parts that are still raw |

In the full process, Baker is the only one who talks to you, and calls the others when they help. The review is the one call it always makes.

If your tool can run subagents, each agent works separately, and independent work runs at the same time: research questions, alternatives, and the details of separate features. This is faster but uses more tokens. If your tool cannot run subagents, Baker takes on the other roles itself, except the review.

The review should come from someone who has not seen the conversation. Toothpick runs as a separate agent where possible. Otherwise, Baker gives you a request to paste into a new conversation, and continues from the result. You can also have the review done in the same conversation. It is less independent, so Toothpick has to back every check with a quote from the documents.

## Model and effort

halfbaked tells the AI what a good plan is and leaves much of the method to it, so the model you run it on matters. If the questions or the documents feel shallow, raise your tool's effort or thinking setting first, or use a stronger model, before adding instructions of your own.

## What you get

Plain Markdown files in your project:

```
plans/<plan name>/
  PRD.md
  policies/        rules that apply across the whole product
  requirements/
  features/
  specs/
  flows/
  decisions.md     what was decided, why, and what was rejected
  questions.md     what is still open, each with a recommendation
  sources.md       existing documents the plan is based on, if any
  review.md        the latest review, if one was saved
```

See [the document format](skills/halfbaked/references/format.md) for every field.

## License

[MIT](LICENSE)
