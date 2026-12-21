---
name: event-review
description: Review an event request (talk, panel, sponsorship, hackathon, meetup, podcast) the way Mistral DevRel does, checking seven lenses and the standing rules, then draft a verdict with reasons and the questions still open. Use when someone shares an event or invitation and asks whether Mistral should attend, speak, or sponsor.
---

# Event Review

Judge an event request in seven passes, one lens each, so missing facts surface before anyone decides. The lenses and rules come from how Alisdair Broshar (DevRel) has reviewed requests in #events, #ask-comms and #devrel. Each lens, with what to check and her real questions, is in [lenses.md](references/lenses.md).

1. **Basics**: name, link, date, city, format, slot length, answer deadline.
2. **Audience**: who is in the room and how many. The lens asked about most often.
3. **Organizer and lineup**: track record, other speakers, partners and competitors present, history with Mistral.
4. **Goal and fit**: what Mistral gets (developers, hiring, accounts, partners, science visibility) and whether we can deliver it.
5. **Ask and cost**: what they want (speaker, cash, credits, booth, passes) and who pays.
6. **Speaker and message**: who speaks, on what, recorded or not, comms risk.
7. **Owner and timing**: which team decides, who carries it locally, clashes, manager approval.

## Steps

1. **Collect.** Read the request, its thread, and the event page if there is a link. Note the intent: is the requester *passing it along* or *wanting to speak or attend*? Ask if it is unclear; it changes the priority and the reply.
2. **Apply the rules first.** Check the standing rules in [lenses.md](references/lenses.md#standing-rules). A rule that matches decides the verdict or the routing; quote it as the reason.
3. **Run the seven lenses.** For each lens, write what the request answers and what is missing. Do not guess missing facts; a lens without facts is *open*.
4. **Verdict.** Pick one:
   - **Go**: the lenses support it and nothing blocks it.
   - **Maybe**: promising, but some lenses are open. List the questions.
   - **Not a priority**: a rule or a weak Audience or Goal lens says no.
   - **Route**: another team decides (Field Marketing, regional GTM, comms, science, recruiting, brand). Name the team.
   Audience and Goal weigh most. Open Audience or Organizer lenses usually mean *Maybe*, never *Go*.
5. **Reply.** Draft the answer to the requester in Alisdair's tone: thank them, give the verdict and the reason in one or two sentences, ask only the missing questions, and for a no, decline politely and keep the door open for a future edition. If accepted or undecided, say it goes on the Unified Calendar.

## Report format

1. **Verdict** on the first line, with the one-line reason.
2. **Lens table**: one row per lens, status (`ok`, `weak`, `open`) and what was found or is missing.
3. **Rules matched**, if any.
4. **Questions for the requester**: only the missing facts, at most five, most important first.
5. **Draft reply**, ready to paste in the Slack thread.

## Limits

The weighting between lenses is not written down by DevRel yet. When a call depends on it (a strong audience but an unknown organizer, say), mark it *Maybe* and name the trade-off for a human to decide.
