---
name: seven-sins
description: Use when asked for a seven-sins, full-spectrum, or balanced review of a branch or PR, covering code shape, static checks, tests, concurrency, production behavior, CI and deploy, and judgment calls.
---

# Seven Sins

A strict review that hunts seven kinds of sin, one pass each, so structural findings stop crowding out bugs, races, rollout risks and broken deploys. Lens 1 keeps the full bar of [thermo-nuclear-code-quality-review](/Users/thomas.chardonnens/Dev/dashboard/.agents/skills/thermo-nuclear-code-quality-review/SKILL.md); lenses 2 to 7 give the other layers the same weight.

The seven lenses, each defined with its checklist in [lenses.md](lenses.md):

1. **Shape**: the design makes the right thing the easy thing.
2. **Static**: a type checker, linter or formatter could flag it.
3. **Tests**: a test on examples would catch it, or a test is missing.
4. **Concurrency**: an interleaving or a partial failure breaks it.
5. **Production**: it misbehaves, stays invisible, or can't be turned off in prod.
6. **Pipeline**: CI, migrations, release branches or deploy will break or miss it.
7. **Judgment**: a decision no tool can make.

## Steps

1. **Scope.** Diff the branch against its merge-base and read the connected code, not only the diff. Write the blast-radius list: every caller, sibling handler with the same pattern, other consumer (SDKs, la-console, le-chat, other services), deploy surface (Helm, vortex, MAIS chart), dashboard, alert and flag the change touches or should touch. When an endpoint changes which rows it returns, list every consumer of the endpoint (grep its path), not only the consumers of changed fields, and say what each one does with the missing rows. Done when every changed public symbol and endpoint has its callers listed.
2. **Run the seven lenses, one at a time.** Give each lens a fresh pass over the diff and the blast-radius list, using its section of lenses.md. When you can spawn subagents, dispatch one per lens in parallel, each with the diff range, the blast-radius list and its own lens section. A lens returns findings, or *clean* with the list of what it checked. Done when all seven lenses have returned.
3. **Prove.** A Tests or Concurrency finding needs proof: a failing test or script you ran, or a step-by-step interleaving trace with the starting state, each actor's step, and the end state that breaks. Every other finding cites `file:line` and a concrete trigger. Turn a finding you can't prove into a question.
4. **Pick a fix level.** For each finding, name the highest layer that would make the mistake impossible next time: architecture, then type, then lint, then test, then model, then runtime guard, then CI gate, then a written rule. Put it in the finding (`fix level: type`).
5. **Merge and cross-check.** Merge findings that two lenses reported into one, under the lens with the highest fix level, citing both. Then check each proposed fix against the other lenses' findings: a fix that would cause another lens's bug (a typed ORM select that a soft-delete loader filter then hides) gets that caveat written into the fix.
6. **Report** in the format below.

## Balance

Every lens appears in the report, with findings or with *clean* plus what it checked. The main section holds at most three findings per lens, the highest-conviction ones; the rest go in a short *More* section. A lens with nothing real reports *clean*. It gets an equal pass, not a quota to fill.

## Report format

1. **Verdict** on the first line: approve, or request changes. Request changes only for a proven finding that would break prod once deployed, a data loss or security hole, or a presumptive blocker from thermo-nuclear.
2. **Coverage table**: one row per lens with its status (`2 findings`, `clean`) and what was checked, in one line.
3. **Findings** grouped by lens, each written as:
   - severity (blocker, major, minor, nit), `file:line`
   - the problem, with its concrete trigger ("a PATCH with a new client_id keeps the old auth method")
   - the fix, and the fix level
   - the proof, for lenses 3 and 4
4. **More**: the overflow, one line each.
5. **Questions**: the Judgment items, each with your recommended answer.

When posting on GitHub, keep each inline comment to two short lines: the problem and the fix.

