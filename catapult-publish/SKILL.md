---
name: catapult-publish
description: Publish an HTML explainer, page or static site from ~/Dev/html-explainers to Catapult, the internal tailnet host, and return its catapult.cheetah-koi.ts.net link. Use when asked to publish, upload, share or host an HTML page or explainer on Catapult, or to update one already published.
---

# Publish to Catapult

Catapult serves static sites to the Mistral tailnet at `https://catapult.cheetah-koi.ts.net/<slug>/`. Each upload adds a version to a project, and the link always shows the latest one.

Run the script. It reads `CATAPULT_API_KEY` from `~/.zshrc`, creates the project if needed (unlisted, no expiry), uploads, and checks that the link answers 200:

```sh
~/.codex/skills/catapult-publish/scripts/publish.sh [path] [slug] [notes]
```

- `path`: an `.html` file (uploaded as `index.html`) or a folder that contains `index.html`. Defaults to the most recently changed entry in `~/Dev/html-explainers`.
- `slug`: defaults to the file or folder name without `.html`. Use lowercase letters, digits and hyphens. Reuse the same slug to update a page; the link stays the same.
- `notes`: version notes, default `v<date>`.

The script prints the URL. Give it to the user.

Catapult's content policy blocks scripts, styles, fonts and fetches from other origins, including CDNs and Google Fonts. The script warns about the external `src`, `<link href>` and `@import` URLs it finds; inline or bundle them before publishing, or tell the user what will not load. Plain `<a href>` links are fine.

Other API calls (base `https://catapult-host.cheetah-koi.ts.net/api/v1`, header `Authorization: Bearer $CATAPULT_API_KEY`; spec at `/openapi.json`):

- Expiry: `PATCH /projects/<slug>/ttl` with `{"expires_at": "<ISO date>"}` or `null`.
- Keep only the latest version or rename: `PATCH /projects/<slug>` with `{"keep_latest_only": true}` or `{"name": "..."}`.
- Share editing: `PUT /projects/<slug>/collaborators/<email>`.
- Delete: `DELETE /projects/<slug>` — only when the user asks.

