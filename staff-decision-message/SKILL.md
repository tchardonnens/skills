---
name: staff-decision-message
description: Draft or revise public engineering decision messages for readers with little or no context, using a staff-engineer voice, clear background, evidence, trade-offs, a recommendation, and an explicit decision request. Use for Slack posts, public-channel questions, migration or architecture decisions, and cross-functional requests for input from Product or Staff+ engineers.
---

# Staff Decision Message

Write a self-contained message that lets an informed but unfamiliar reader understand the decision and respond without reading an earlier thread.

## Build the argument

1. Open by saying why input is needed and name the decision plainly.
2. Give only the background required to understand the system today, the intended end state, and why a choice exists now.
3. Explain the relevant mechanism in plain language. Translate implementation details into their operational or product consequence.
4. Separate:
   - established facts about the design or system;
   - observed evidence, including reliability data;
   - risks or unknowns;
   - engineering judgment and recommendation.
5. Quantify scale, frequency, failure rate, or operational cost when the information is available. Do not invent numbers.
6. Present the genuinely viable options neutrally. For each, state the benefit, cost, and failure mode that matters to the decision.
7. Make a clear recommendation and connect it to the evidence and required consistency or reliability level.
8. End with the exact decision or input needed, and name the audience who should weigh in when relevant.

## Use this shape

Adapt the structure to the decision rather than forcing headings into a short Slack message:

```text
Hi all — I'd like input on [specific decision].

[Current system and intended end state in two or three sentences.]

[What is already implemented or proposed, how it behaves, and concrete evidence or scale.]

The decision is [plain-language decision]. The viable options are:
- [Option]: [benefit], with [cost/risk].
- [Option]: [benefit], with [cost/risk].

My recommendation is [choice], because [evidence-based reason].

I'd especially like input from [audience] on [specific policy, guarantee, or trade-off].
```

## Voice and calibration

- Sound like a staff engineer inviting a decision: informed, candid, calm, and collaborative.
- Be concise enough for a public channel, but do not assume knowledge of the project, prior discussion, acronyms, or code names.
- Use technical terms only when they sharpen the decision, and define them on first use.
- Treat the recommendation as a reasoned position, not a foregone conclusion.
- Surface uncertainty explicitly. Do not turn assumptions into facts.
- Put the decision and its product or reliability consequence above low-level implementation detail.
- Avoid advocacy disguised as certainty, false equivalence between options, excessive chronology, and an ask buried at the end without a named choice.

Before returning the draft, verify that a near-zero-context reader can answer: What exists today? What is changing? Why is a decision needed? What does the evidence show? What are the options? What is recommended? What response is being requested from me?
