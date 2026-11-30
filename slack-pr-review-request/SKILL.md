---
name: slack-pr-review-request
description: Post a review request for one or more GitHub PRs on Slack in the team's format (size emoji + linked title, short context, ask). Use when asked to post, share, announce, or ask for review of PRs on Slack, e.g. in #eng-connectors-platform-backroom.
---

# Slack PR Review Request

## Channel

- Default: #eng-connectors-platform-backroom (`C0941UR45G9`), unless the user names another.
- If unsure about the format, read the last ~30 messages of the channel first and match them.

## Gather

For each PR: `gh pr view <n> -R <repo> --json title,url,additions,deletions,changedFiles` and `gh pr diff <n> -R <repo> --name-only`.
- Drop the `[CON-…]` ticket suffix from the title.
- Pick the size emoji from the real diff (lockfiles, generated SDK and specs count less; tests count less):
  - `:pr-xs:` a few lines
  - `:pr-s:` up to ~150
  - `:pr-m:` up to ~400
  - `:pr-l:` more
  - If the raw size is misleading, say so: `:pr-l: (But really :pr-m:, most of the changes are tests)`.

## Format

One PR:
```
:pr-s: <https://github.com/mistralai/dashboard/pull/123|feat(scope): title>
<one or two lines of why, only if it is not obvious>
```

Several PRs (stacked or related):
```
Two stacked PRs for <what> (on top of <base, if any>):
• :pr-m: <url|title>
• :pr-m: <url|title>
Context: <one line on what each does / why>
Reviews welcome :pretty-please:
```

Rules:
- Link text is the PR title, never the number or the bare URL.
- Stacked PRs: list bottom to top.
- Keep it short: no headings, no long bullet text, no em dashes.
- `cc <@USERID>` only when the user names someone or a person is directly concerned (e.g. their old FIXME).
- Optional emoji at the end: `:pretty-please:`, `:pray:`, `:houba-please:`.

## Post

- Post as a top-level message with `slack_send_message`, unless the user asks for a thread or a draft.
- Report the message link back, and record the post with cairn (pr-tracking) if relevant.
