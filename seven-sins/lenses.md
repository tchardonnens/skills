# Lenses

Each lens below lists its question, what to hunt for, and how to check it. The hunt lists come from the subjects reviewers raised most often on this team's PRs between June and December 2026.

## 1. Shape

**Question:** Is there a restructuring that deletes complexity instead of moving it?

Apply the full thermo-nuclear bar ([SKILL.md](/Users/thomas.chardonnens/Dev/dashboard/.agents/skills/thermo-nuclear-code-quality-review/SKILL.md)): the code judo move, files crossing 1,000 lines, special cases bolted onto shared flows, logic in the wrong layer, thin wrappers. Hunt especially for:

- **Bad states the types allow.** Several booleans or a nullable pair that can contradict each other: model one union (`none | pending | found{workflow}`, `Deactivation(reason, at) | None`). Optional arguments with one caller that always passes them: make them required.
- **One rule, many places.** The same field list, enum, policy or decision written in several files, or a hand-synced copy of a generated enum: one source of truth that the rest derives from.
- **Identity and trust in the type.** A verified identity and a caller-claimed one share a type, or a security check rides on a loose attribute: separate types, so only a verified value reaches the sensitive call.
- **The canonical helper.** A near-copy of an existing helper, component or client (kazekit, keel, Aura, `tests/factories.py`): reuse it.
- **Fewer flags.** Each flag doubles the paths. Ask whether the new one can be always on.

## 2. Static

**Question:** Could a type checker, linter, formatter or a repo convention have flagged this without running anything?

- Dead code: functions with no caller, branches the query already excludes, defaults no caller uses.
- Type escapes: `Any`, `**kwargs: Any`, `cast`, `type: ignore`, raw rows read by column name, string types too wide for the union they hold.
- Config files: duplicate YAML keys (last one wins silently), lockfile drift from `pyproject.toml`, pins that conflict with another package.
- Conventions in the nearest `AGENTS.md`: rationale and incident history in comments, `file:line` references that will go stale, i18n key casing, design-system colors and components, Grafana panel descriptions, dashboard import boundaries.
- Changes to files unrelated to the PR.

**Check:** run the project's typecheck and lint on the touched files. When a finding repeats a known pattern and no lint catches it, propose the lint (fix level: lint).

## 3. Tests

**Question:** If you revert each behavior change, which test fails?

- **Revert check.** For each changed behavior, find the test that would go red. None found: that's the finding. Revert the line and run the test file when it's cheap.
- **Weak assertions.** Single fields instead of the full body, expected values built with the code under test, mocks of the unit being tested, call-order lookups (`calls.at(1)`), tests that pass even with the old behavior.
- **Real boundaries.** Repository SQL tested only through mocks: ask for a real-DB test. Router tests that mock the whole service layer.
- **Edge inputs.** Empty and `None`, page two of a paginated API, header casing (`Accept-Language` against `accept-language`), special characters in secrets (`/ = + % @ :`), private-key credentials beside client secrets, every locale of a new string, `SecretStr` and other redacting serializers, ORM loader criteria that hide soft-deleted rows, PromQL on an absent or zero series.
- **Cross-service contracts.** Regenerated SDKs and OpenAPI specs that dropped fields, required fields old callers don't send, permission gates that disagree between UI, BFF and API, cross-tenant isolation.

**Check:** prove each finding by running a test or a script. Prefer property-based or parametrized cases when the input space is wide.

## 4. Concurrency

**Question:** What breaks when two actors interleave, or when a step fails halfway?

1. List the actors: concurrent requests, workers, retries, schedulers, old and new pods during a rolling deploy.
2. List the shared state: rows, secret versions, revisions, caches, locks, sessions.
3. Walk the interleavings that matter:
   - write against delete
   - a stale write landing after a newer one
   - a crash between two stores (Postgres and the Secrets API)
   - a retry after partial success, where the retry no longer sees what to clean up
   - a lock TTL shorter than the work it guards
   - a cache entry published before the thing it caches is ready
   - a check on a snapshot read outside the write transaction

**Check:** if the repo's Makefile has a `formal` target, run `make formal` and report the command and result; a failure is a finding, with the model checker's counterexample as its trace. The models are written by hand, so a pass only counts if they still match the code: compare each changed step, lock and shared variable with its model, and report any drift as a finding. If the target can't run (missing Java or `tla2tools.jar`), say so instead of reporting *clean*.

Write each finding as a trace: starting state, each actor's step in order, the end state that violates the invariant. With three or more actors, or a revision or lifecycle protocol, recommend a TLA+ model or extending an existing one (`primitive-kit/formal`, `ts/cli/formal`, the integrations OAuth refresh model). Use the `pstack:statechart` or `pstack:create-formal-verification-skill` skills for that.

## 5. Production

**Question:** Once deployed, will we see it working, notice it failing, and be able to stop it?

- **Visibility.** Metrics and logs on the new paths, including the error, skipped and legacy paths. Span status set on failure. Logs and errors free of secrets (`str(e)` on a validation error can echo the input).
- **Alerts and dashboards.** Thresholds checked against real traffic volume, ratios that return no data or NaN on quiet windows, panels that blank exactly when they should alarm.
- **Off switch.** Flag defaults that fail closed, kill switches a deploy doesn't undo, staging before prod.
- **Destructive operations.** Limits guarded at render or startup (`maxAgeDays >= 1`, `maxDeletes`), dry-run by default, who else can run the job (RBAC, VAP).
- **Load and cost.** Timeouts on outbound calls, load on shared dependencies (OpenBao, the database), per-request work that should be built once (clients, SSL contexts).

**Check:** read the deploy config, flag definitions and alert rules in the blast-radius list. Query Grafana for current volume when a threshold depends on it.

## 6. Pipeline

**Question:** Will CI catch problems in this change, and will it ship cleanly through every environment it reaches?

- CI runs the tests of the touched project. The checks that would fail are run locally first.
- `uv lock --check`, regenerated OpenAPI specs and SDKs committed, no conflict markers.
- Migrations safe during a rolling deploy: old pods against the new schema, constraints dropped only after the old code is gone, `CREATE INDEX CONCURRENTLY` with `statement_timeout` lifted, post-deploy migrations actually run.
- Helm and kustomize renders, image tags CI actually builds, release branches and the MAIS chart (see the `mais-impact` skill), deploy ordering between services.

**Check:** run the cheap ones (lock check, typecheck, the touched test file, a Helm template) and report the command and result.

## 7. Judgment

**Question:** Which decisions here can no tool make?

Only items that need a person:

- Is the change needed now, and is the PR scoped to one change?
- Product or security tradeoffs, and who owns the decision (another team, IAM, security).
- Names of public concepts, API fields and permissions, and whether they match existing ones.
- Rollout order and follow-up tickets.

Write each as a question with your recommended answer. When a judgment item keeps recurring across PRs, suggest the check that would settle it next time (fix level: the highest layer that fits).

