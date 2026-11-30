---
name: ui-before-after-screenshots
description: Add before/after screenshots to a pull request that changes visible UI. Use whenever you open, ship, or update a PR (or PR description) that changes what a user sees, including React/TSX components, styles, copy, or layout, even if the user does not ask for screenshots.
---

# UI before/after screenshots

A PR that changes visible UI isn't done until its description shows a **Before** and an **After** screenshot of the same screen in the same state.

## When it applies

- Any visible change: new or moved fields, copy, layout, styles, states.
- It doesn't apply to pure refactors with identical output, or to tests and types only. Say "no visual change" in the PR body instead.

## Workflow

1. **Pick the state.** Choose the exact screen and state the diff changes, such as a selected flow, an opened panel or an error state. Use identical data for both shots.
2. **Render both versions.** For dashboard apps, first use the PR preview environment (see `dashboard-pr-previews`). Otherwise use the cheapest renderer that works:
   - An existing Storybook story. Otherwise, a throwaway story that mounts the component with fixed props or form defaults.
   - The local app, only if it runs without real backends or auth.
   - Render "before" from `origin/main` (or the stack's base branch) and "after" from the PR branch. Swapping one file with `git show <branch>:<path> > <path>` under a running dev server is enough. Restore it with `git checkout -- <path>`.
3. **Capture.** Use `scripts/shot.mjs` with an installed `playwright-core`. Screenshot the component element, not the whole page, at `deviceScaleFactor: 2`. View both images and confirm the change is visible before you publish.
4. **Publish.** `gh` can't upload images. Store the PNGs in a signed orphan commit on a throwaway branch and link them by commit SHA (see below). Add the section below to the PR body with `gh pr edit --body-file`.
5. **Clean up.**
   - Remove throwaway stories and config from the repo. Use `mv` to a temp dir, since `rm -rf` is blocked.
   - Stop the dev server.
   - Leave the user's uncommitted changes untouched.
   - Keep copies of the images in `~/Dev/html-explainers/<topic>-screens/`.
   - Tell the user to delete the screenshot branch after the merge.

PR body section:

```markdown
## Before / After
<How to reach the screen, e.g. Add connector → Custom → OAuth2 → flow "…">

| Before | After |
| --- | --- |
| <img src="https://github.com/<org>/<repo>/blob/<sha>/before.png?raw=true" width="360"> | <img src="https://github.com/<org>/<repo>/blob/<sha>/after.png?raw=true" width="360"> |
```

Hosting the images (in zsh, wrap variables in braces before a `:`):

```sh
B=$(git hash-object -w before.png); A=$(git hash-object -w after.png)
T=$(printf "100644 blob ${A}\tafter.png\n100644 blob ${B}\tbefore.png\n" | git mktree)
C=$(git commit-tree -S "${T}" -m "chore: PR screenshots")   # dashboard requires signed commits
git push origin "${C}:refs/heads/<user>/<branch>-screenshots"
```

## dashboard specifics

- Never install dependencies (see `user-run-package-commands`). Use the main checkout's `node_modules` if the worktree has none.
- Storybook lives in `ts/apps/storybook`. To load only the throwaway story:
  1. Copy `.storybook` to `.storybook-tmp`.
  2. Narrow `stories` to the one story file.
  3. Run `./node_modules/.bin/storybook dev -c .storybook-tmp -p 6006 --no-open --ci` in a persistent TTY session. A backgrounded process dies with its shell.
  4. Stories import via `iframe.html?id=<story-id>&viewMode=story`.
- Fixes for missing local packages:
  - **monaco/shiki:** alias `@mistral/ui/code-editor` to a stub that exports `() => null`.
  - **`@mistral/streaming-log-viewer/styles.css`:** point `preview.tsx` at a temp CSS file that imports `tailwindcss`, `@mistral/ui/web.css` and `@mistral/next-commons/styles.css`, plus `@source` lines for the component's package.
- Playwright:
  - `PW=$PWD/node_modules/.pnpm/playwright-core@<ver>/node_modules/playwright-core/index.mjs`.
  - If its browser revision isn't cached, set `CHROME` to a cached binary under `~/Library/Caches/ms-playwright/chromium_headless_shell-*/chrome-headless-shell-mac-arm64/chrome-headless-shell`.

## If you can't render it

Ask the user for screenshots before you call the PR done. Never ship a placeholder.
