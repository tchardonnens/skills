---
name: dashboard-pr-previews
description: Use to check a dashboard PR's UI change on a deployed preview instead of a local dev server, and to get before/after screenshots. Every dashboard PR that touches a frontend app gets a preview environment, announced in a PR comment.
---

# Dashboard PR preview environments

Buildkite (`dashboard-prs`) deploys a preview for each frontend app a PR touches. The `mistral-warden` bot posts one comment per app when it is live:

- la-console: `https://pr-<n>.console-preview.globalaegis.net`
- le-chat-web: `https://pr-<n>.chat-preview.globalaegis.net`
- settings-manager: `https://pr-<n>.admin-preview.globalaegis.net`

Each comment includes the deployed version (`/version.txt`, ends in `git-<sha>`) and the Buildkite step link.

## Use it before you start a local dev server

1. Find the preview: `gh pr view <n> --json comments --jq '.comments[] | select(.author.login=="mistral-warden") | .body' | grep -i "preview is ready"`.
2. Check it serves your latest commit: `curl -s https://pr-<n>.<app>-preview.globalaegis.net/version.txt`. If the sha is older than your push, wait for the new preview step.
3. Previews sit behind SSO (`auth.globalaegis.net`), so curl and headless Playwright get a 302. Use a signed-in browser. If browser control is blocked, send the user the preview URL with the exact page and state to check.
4. **After** shot: the preview. **Before** shot: the same page and state in production (console.mistral.ai, chat.mistral.ai), which runs `main`.

Only fall back to a local dev server when no preview exists (backend-only app, or a failed preview step).
