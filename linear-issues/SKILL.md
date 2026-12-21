---
name: linear-issues
description: Rules for creating or editing Linear issues. Use whenever you create, update, or split Linear issues (save_issue, issue lists for a project or milestone).
---

# Linear issues

## Never link issues as blockers or dependencies

Do not set `blocks`, `blockedBy`, or any other dependency relation between issues, and do not ask Linear to model the order of work. These links make issues and projects unreadable.

- When creating issues, leave `blocks` and `blockedBy` empty.
- When editing an issue that already has such links, do not add more. Remove them only if the user asks.
- If the order of work matters, show it with milestones and the order you create issues in. If a dependency on another team must be known, write one plain sentence in the description, for example "Needs IAM offline grants (MAIS 2027.2)."
