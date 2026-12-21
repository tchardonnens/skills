---
name: html-explainer
description: Build HTML explainer pages, animations and visual docs in the warm "paper + ink" isometric style (JetBrains Mono, cream background, hard offset shadows, stepped diagrams with 3D boxes and moving request dots). Use whenever creating or restyling an HTML page, animation, or visual explainer, unless the user asks for a different look.
---

# HTML explainer style

The look is copied from designed-to-scale.vercel.app: cream paper, near-black ink, pastel tiles, monospace text, chunky outlined chips and buttons with a hard `1.5px 2.5px 0` ink shadow, and diagrams made of isometric boxes you step through.

## Start from the template

Copy `assets/template.html` to `~/Dev/html-explainers/<name>.html` and edit it. It is one self-contained file: no build step and no libraries. It includes:

- **Design tokens** in `:root` (`--paper`, `--ink`, `--green`, `--violet`, `--orange`, `--blue`, `--yellow`, `--rust`, …) plus ready classes: `.card`, `.pill`, `.btn` / `.btn.primary`, `.tag.problem|technique|result`, `.callout` / `.good` / `.warn`, tables, `.grid2` / `.grid3`.
- **A stepped diagram**: an isometric stage on the left, a step panel on the right (title, tag, body, Back/Next) and a numbered rail below. Arrow keys step, R replays, and `#3` in the URL opens step 3.
- **The engine.** Only edit the `NODES` and `STEPS` block at the top of the script:
  - `NODES`: a `color` token, a chip `label`, an `icon` drawn on the top face (a name from `ICONS`, see Icons below), and optionally a height `h`. **No positions**: the engine places nodes in columns that follow the links (a source on the left, its targets to the right), orders each column by its parents, and widens the gaps until no box, chip, or link label touches another. Override only if needed: `col`/`row` to force a column or order, `x, y` to pin a node, `w, d` for a bigger footprint.
  - `STEPS`: `show` (visible nodes), `hot` (outlined in rust), `links` (`[from, to, {kind:'req'|'res'|'both', style:'dashed'|'bad', label, flow, bend}]`), and `body` HTML. Links bend around boxes they would cross, and link labels pick the first free spot along the link. Set `bend` only to override.
  - The engine draws the boxes back to front, fits the camera to every node so it never moves between steps, draws links in, and moves request (orange) and response (green) dots along them in one `requestAnimationFrame` loop. Nodes that appear in a step pop in.

- **Zoom and pan** on the stage: drag to pan, ⌘/pinch-scroll to zoom at the cursor, `+`/`−`/`⤢` buttons, double-click or `0` to fit. Plain scroll still scrolls the page.
- **Link labels** draw in their own layer above the boxes, so chips are never hidden under a node.
- **Readable prose**: wrap everything under the diagram in `<div class="prose">` (max 920px). Body text, table cells, callouts and the step panel use the system sans (`--sans`, 16px); headings, labels and code stay in JetBrains Mono.
- **Code blocks** in `.prose` and in the step panel are dark (`#2a2621`) and auto-highlighted (YAML keys/strings/bools/numbers/comments, `KEY=value` env lines). Panel `<pre>` wraps long lines. In `body` strings, write newlines as `\n`.
- **Neutral badges**: `.badge` is a thin grey outline; the only colour is a dot, `<i class="on">` green, plain `<i>` grey. Use them for on/off status instead of coloured pills. `.kind` + `.kind-head` make a titled card with badges.
- **Tags** `before`/`after` (neutral / mint) for before-after stories.

Delete the stepped section if a page doesn't need a diagram. Keep the tokens and component classes either way.

## Icons

Set `icon` to a name from the template's `ICONS` set; the engine draws it as an ink line icon printed on the lid. Pick by what the service does, and use the same icon for the same role across pages:

| Role | `icon` |
|---|---|
| person, end user | `user` |
| web UI, frontend | `browser` |
| outside SaaS, third party (Slack, GitHub, Notion…) | `globe` |
| webhook or event receiver | `webhook` |
| load balancer, API gateway, proxy | `gateway` |
| router, dispatcher, matcher | `route` |
| app server, API service | `server` |
| background worker | `worker` |
| consumer that picks up events and starts work | `consumer` |
| queue, event stream, topic | `queue` |
| database | `database` |
| one table or row | `table` |
| cache | `cache` |
| object storage, bucket | `storage` |
| workflow engine, orchestrator (Temporal) | `workflow` |
| scheduler, cron, timeout | `clock` |
| secrets, credentials, tokens | `key` |
| auth, permissions, policy | `shield` |
| LLM, model, agent | `llm` |
| notification | `bell` |
| email | `mail` |
| code, repo, SDK | `code` |
| run, execution | `play` |

If no role fits, add a 24×24 stroke-only icon to `ICONS` (Lucide paths work as is) instead of using an emoji. Emoji still render, as a fallback.

## Mistral pixel icons

For Mistral-branded pixel art, use the design system icons instead of drawing your own: `~/Dev/html-explainers/mistral-pixel-icons.js` (140 icons from `ts/packages/ui`; browse them at `https://docs.localhost/mistral-pixel-icons.html`).

```html
<script src="mistral-pixel-icons.js"></script>   <!-- pages live next to it in ~/Dev/html-explainers -->
<i data-mpi="rocket"></i>                          <!-- sized by font-size, 1em by default -->
```

- In JS (node lids, cards): `MistralPixelIcons.svg("cat-workflows")` returns the SVG string.
- Monochrome set (`check-pixel`, `bell-pixel`, `flag-pixel`…) follows `color`; the decorative, `cat-*` and `illustration-*` sets keep their palette.
- `catapult-publish` inlines the library automatically when a single page links it.
- To refresh from the repo: `~/Dev/html-explainers/mistral-pixel-icons-src/build.sh && python3 build.py` (in that folder).

## Rules

- Keep the palette, the font, and the hard-shadow chips and buttons. Don't add dark mode, gradients, glow, or other fonts.
- Colour means something: orange is a request, green is a response or OK, rust is the highlight or problem, violet is a key idea. Add a `.legend` when dots or colours carry meaning.
- For a fix or change, tell it as before/after step pairs in the animated diagram (one pair per fix), not as static side-by-side cards.
- Keep nodes on one row or diagonal when you can, and reuse node slots across steps; every extra node widens the camera for all steps.
- Show the real callers of a service (e.g. UI → backend → service), and pick one concrete example request (e.g. a web search tool call) rather than every path.
- One idea per step, 1–3 short sentences in `body`, and at most one `.callout`. Tables and prose go below the diagram in `.card`s.
- Don't write coordinates; let the layout place nodes. Check the console after editing: the self-check asserts that every node a step uses exists and every icon name is in `ICONS`, and warns `link label "…" still overlaps something` if the layout could not clear a label. Fix that with `col`/`row`, a pinned `x, y`, or `bend`.
- Before you hand a page over, open it in a browser (Chrome DevTools MCP, `file://` URL), take a screenshot, step through every step, and fix overlaps.
- Pages generated by a script (`*-src/` folders) keep their script. Put the tokens and classes in the script's template instead of hand-editing the output.
