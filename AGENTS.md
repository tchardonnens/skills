## Referring to pull requests

- Name a PR by its title, as a Markdown link to the PR: [secrets-api: retry identity batch-delete and give it 30s](https://github.com/mistralai/dashboard/pull/74692).
- Never refer to a PR by its number (#74692, dashboard#74692), and don't mention its ticket number (CON-1234) either. Drop the `[CON-…]` suffix from the title.
- If you don't know the title, look it up with `gh pr view <n> -R <repo> --json title,url`.

## UI pull requests

- Every PR that changes visible UI gets before/after screenshots in its description. Follow the `ui-before-after-screenshots` skill.

## Commenting on pull requests

- Keep every PR comment you post short and simple to understand: no more than 2 lines.

## Worktrees

- Create every git worktree, for any repo, under `~/Dev/worktrees/<repo>/<branch-with-slashes-as-dashes>`, never as a sibling in `~/Dev`.
- For dashboard, use `WORKTREES_DIR=~/Dev/worktrees ~/Dev/dashboard/scripts/worktree/worktree.sh`. For other repos: `git -C ~/Dev/<repo> worktree add ~/Dev/worktrees/<repo>/<branch> ...`.

## HTML explainers

- Save every animation, HTML page, or visual explainer you create in `~/Dev/html-explainers/`, never at the root of `~/Dev` or inside a repo, unless the user names another place. Build them with the `html-explainer` skill (template at `~/.codex/skills/html-explainer/assets/template.html`).

## Fast test loop

- While iterating, run only the test file you touched, in parallel where the runner supports it (`pytest -n auto`, debug `cargo test --test <name>`), and pipe output through `tail`. Run the full suite once before pushing.

## Verification with provable (pstack)

- When working with `pstack` (e.g. `/pstack:poteto-mode`) on backend or multi-service changes in `dashboard`, use `provable` to run hermetic tests and produce concrete proof that the changes work end to end — don't stop at unit tests or mocks when a real service graph can verify the behavior.
- Use `setup-provable` if Blokhus isn't set up yet, and `bootstrap-journey-test` when scaffolding a new multi-service scenario in `user-journey-tests/`.
- Iterate fast on local Docker (`PROVABLE_RUNTIME=docker`), verify green on cloud Blokhus before finishing, and report the exact commands and observed outputs (failing before / passing after for fixes or new behavior) as evidence.

## Scripted workflows

- Commit + push + draft PR: `ship "<conventional commit message>" [pr-body-file]`. It rebases and retries if the branch moved, and reuses an existing PR. Write the PR body to a temp file from the repo's PR template first.
- CI: never wait for CI by default; only when the user explicitly asks. Then use `ci [pr]`, which waits for checks and prints only failing checks with the tail of their logs (`--no-wait` for a snapshot). Don't poll `gh pr checks` or `gh run view` by hand.
- Rebase on main: `sync-main`, then `git push --force-with-lease`.
- Run `git status`/`git diff` once before shipping, not after every edit.

## Batched reads

- Put independent reads in one call: several `rg`/`sed -n` joined with `;` or `echo ===` separators, and parallel tool calls in one turn. Never read one file per step when you already know the next three.
- Spawn read-only subagents only for 2+ independent questions that each need 5+ reads (e.g. "how does service A do X" and "how does service B do Y"). Ask each for a short answer with file:line references, not raw file contents. Don't spawn for a single grep.

## Rex tab names

- When working on a PR in Rex (review, fix, ship), name the tab and session after the PR title, not a generic label like "review code quality". Look it up with `gh pr view <n> -R <repo> --json title`, drop any `[CON-…]` suffix, then `rex session rename "$REX_SESSION" <title-as-lowercase-hyphenated-slug>`.

## Answers and reviews

- Lead with the plain answer: what happened and what I need to do, with a small example. Details come after.
- For PRs, rollouts and scripts, state up front what could break, how you checked it, and how to turn it off or roll it back.
- For code reviews, start with the verdict (approve or request changes), then only the findings that matter, with nitpicks marked as nitpicks.
- When posting a review on GitHub, use `REQUEST_CHANGES` only if merging to main would break prod once deployed. Otherwise post it as `COMMENT`, even for strict reviews.

## Spending tokens with agency

From [Spending Tokens with Agency](https://app.notion.com/p/4386ba59a7fe8147b358f743acdf3e6e).

- Improve, don't rebuild. Build on what exists so efforts compound; never propose or write a full rewrite or a replacement POC of an existing stack.
- Find the owners first ([Teamstral](https://teamstral.apps.mistral.run/), CODEOWNERS, `lgtm`). Check whether they already know about or are working on the problem before changing their code.
- Spikes and explorations are fine with the owning team's visibility. Frame them as help for that team's constraints and roadmap.
- Aim for small, mergeable PRs that move adoption or customer success. Avoid noisy exploration PRs that are too disruptive or off direction to merge.
- Be token-aware: tokens have a real cost. Spend effort deliberately and stop work that won't reach production.
