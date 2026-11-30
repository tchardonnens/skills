---
name: linear-project-setup
description: How to create and maintain a Linear project at Mistral so it is picked up by automations (Product Roadmap sync, release notes, weekly Pulse updates, Fire Tracker). Use when asked to set up a new Linear project or check an existing one against the house rules.
metadata:
  short-description: Create a Linear project that feeds the roadmap/release-notes/Pulse automations
---

Source: Notion page "Linear at Mistral — How to set up a project correctly" (Engineering Home / Tools / Linear).

## 1. What counts as a project

A project must have ALL of:
- a clear **Definition of Done** (it has an end)
- a **target date** (maps to at least one quarter)
- a **measurable outcome** (business or technical increment; a decrement counts: sunsetting, tech-debt cleanup)
- a **lead** (project owner), plus members where relevant

Rules of thumb:
- Keep projects small: **2–4 weeks, one lead, one outcome**. Bigger → split it.
- Never create empty shell/placeholder projects. Bundle ongoing streams into themed release projects (e.g. `CLI 2.3`), or keep at most two named catch-alls (`Ops & support`, `Improvements`).
- Hierarchy: **Project** (2–4 week increment) → **Milestone** (one dated stage) → **Issue** (atomic task).
- Use the official **Linear Project Template** (ENG template) when creating.

## 2. Required fields on every project

| Field | Rule |
| --- | --- |
| Name | Clear, non-technical, no codenames, no version/stage tags (pulled verbatim to Roadmap & Release Notes) |
| Summary/description | 1–2 sentences for a non-technical audience, kept current as scope evolves |
| Lead | Always assigned, never empty |
| Team(s) | Owning team + contributing teams — main grouping on the roadmap; missing/wrong team = hard to find |
| Target date | Always required; date of final deliverable (usually GA). Never in the past unless status = Completed |
| Start date | Populated and realistic |
| Status | Aligned with reality: target date < 2 months away → at least `Planned`, not `Backlog` |
| Health | 🟢/🟡/🔴 kept current |
| Dependencies | Track key dependencies explicitly on the project |

## 3. Labels the automations read

- **`GTM Focus`** → the label that makes the project sync to the Notion Product Roadmap (appears within ~1 hour, hourly one-way sync). Add only when ready to surface publicly.
- **`Product` label** → top-level grouping (Studio, Vibe, Mistral Cloud, …).
- **`MAIS Release` label** → must match your dates; never empty or "To be set". Use `Not included to MAIS` where appropriate (Mobile, SDKs…). Everything shipping in MAIS gets the **MAIS** tag 🌽.
- **`Release Note` label** is added automatically by the release-note-publish workflow — never add it manually.

## 4. Milestones

- Add at least one **dated** `Public Preview` or `GA` milestone, or the project won't appear on the main roadmap page. Undated milestones are invisible.
- Recognized prefixes (brackets optional, `GA` and `[GA]` both work): `Internal Testing`, `Private Preview`, `Public Preview`, `GA`.
- NOT recognized: `Public Release`, `PuPr`, `Dogfooding`, typos, undated release milestones.
- Roadmap date pick order: Public Preview date → GA date → project Target date (last resort).
- Hygiene: one clear stage per milestone, each dated; description with context, DoD, links to PRD/spec/design. Engineering milestones (`M1: pipeline`, `RFC`) are fine — roadmap ignores them. Add issues to each milestone so completion % shows per stage. Don't extend milestones past the current quarter without justification. Deployment rollout (Serverless at GA, Private Cloud ~2 weeks later, On-Prem at MAIS cut) is derived automatically — don't write deployment milestones.

## 5. Issues

- Atomic unit of work (PR, RFC, spike). **All issues must be linked to a milestone** (business-as-usual fixes may stay unlinked) and ideally to a PR.
- Right labels, priority, due date when relevant; context + DoD + links to PRD/spec.
- GitHub note: ticket statuses change automatically when linked to a PR (In Progress on open, closed on merge) — no manual status updates.

## 6. Weekly cadence

- **One project update per active project, once a week** (owner: Project Lead).
- A good update covers: Progress (timeline to next milestone, ETA changes, risk level), Concerns/blockers (dependencies, risks, escalations), Updates (what changed this week and why it matters), Next week (expected outcomes and milestones).
- **Stale-project reminder**: the Fire Tracker workflow `tpm-weekly-linear-project-updates` DMs project leads of active projects with no update in the last 2 weeks, with an AI-drafted update as a starting point. If you get that DM, publish an update.
- **Connect the project to Slack**: project → bell (Notifications) → connect your Slack channel. Updates then push to the channel automatically, with two-way comment sync via threads. Tip: one channel per project with the project members, post updates there by default.

## 7. Automations fed by projects

| Automation | Requirement | What it does |
| --- | --- | --- |
| Product Roadmap sync (n8n) | `GTM Focus` label, hourly Linear → Notion | Builds the Notion roadmap. Not showing after 2h? Check the label, then #product-backroom |
| Release notes (`release-note-create`/`publish` + `product-release-note` skill) | A Linear project URL | Drafts release note, creates Notion page, adds `Release Note` label, posts to Slack, opens docs PR |
| Stale project reminder (Fire Tracker) | Active project, no update in 2 weeks | Slack report + DM to lead with AI-drafted update |

## 8. Ownership

- **PM**: project layer (description, PRD, why) + GTM tag on customer-facing projects
- **Eng lead**: milestones & timelines; technical release projects; re-prioritisation
- **Project lead**: DoD, milestones, weekly update, timeline accuracy
- **Product Ops / TPM**: roadmap sync, guidebook, automations

Questions: #product-backroom (roadmap sync) · #ask-eng-tpm (teams)
