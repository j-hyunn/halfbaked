# Planning a feature that uses AI

Use this only when a model generates, predicts, classifies or recommends something the user sees or relies on. Skip it for everything else.

The same input can give different results, and some of them will be wrong. So the plan has to say what a good result is, how it can go wrong, and what happens then.

## Six questions

| Question | Where the answer goes |
|---|---|
| **Fit**: does this need AI, or would a rule, a search or a form do the job more reliably? | PRD Solution, or the FEAT's Rationale |
| **Parts**: what does it depend on, such as data, a model, permissions or a person who checks? | Preconditions, Data |
| **Failure**: in what ways will it be wrong, and which of them hurts the user most? | Exceptions |
| **Experience**: what does the user see when it is right, unsure or wrong, and how do they correct it? | Display, Exceptions |
| **Evidence**: how will we know the results are good, and that they lead to the outcome we want? | Success criteria, PRD Key metrics |
| **Operation**: who watches quality after release, how often, and what happens when it drops? | Business rules, PRD Risks |

These are for checking the plan, not a questionnaire for the user. Answer what the documents already settle, and ask only what passes Baker's rules for choosing questions. Fit comes first: if AI is not needed, the rest does not matter.

## Failure cases

Go through these and keep the ones that can really happen in this product.

- It cannot answer: the information is missing or out of scope.
- It is confidently wrong, and the user cannot tell.
- The input is long, vague, or changes subject halfway.
- The request is rare but matters a lot to the person who makes it.
- It asks for data this user is not allowed to see.
- The data is old, or things have changed since, such as names, structure or rules.
- The same question gets a different answer the second time.
- The model is slow or unavailable.

Write each one as an exception: the situation with a concrete example input, what the user sees, and what they can do next. "Show an error" is not enough for a wrong answer, because the system may not know it is wrong.

## What counts as a good result

- Describe a good result and an unacceptable one, with an example of each, in the success criteria.
- Say how it will be checked: a set of test questions, a person's review, or the user's corrections.
- Do not invent an accuracy target. Without a basis, write `TBD: ...` and ask.
