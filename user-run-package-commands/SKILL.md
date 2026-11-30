---
name: user-run-package-commands
description: Use for work in the dashboard repository whenever setup, validation, testing, formatting, linting, typechecking, builds, or lockfile operations would use pnpm or uv. Run existing local tooling offline; leave dependency installation and private-registry access to the user.
---

# Local package commands

The user's zsh config defines `pnpm` and `uv` functions that fetch private Gemfury credentials from Bitwarden. Never invoke those functions or inspect, retrieve, print, or request their credentials.

Commands that only use already-installed dependencies may run with these prefixes, which bypass the zsh functions, remove inherited Gemfury credentials, and disable network package resolution:

```sh
env GEMFURY_DEPLOY_TOKEN= UV_INDEX_GEMFURY_PASSWORD= COREPACK_ENABLE_NETWORK=0 npm_config_offline=true pnpm
env GEMFURY_DEPLOY_TOKEN= UV_INDEX_GEMFURY_PASSWORD= UV_KEYRING_PROVIDER=disabled UV_OFFLINE=true uv
```

- Use the pnpm prefix for validation scripts and local executables. Inspect an unfamiliar script first to confirm that it does not install dependencies or fetch credentials.
- Run Python tools as `<uv prefix> run --no-sync ...` so uv neither syncs the environment nor downloads anything.
- Offline lockfile checks that do not update the lockfile are allowed.
- If a command fails because a dependency, environment, runtime, or cache entry is missing, stop. Do not remove the offline or `--no-sync` safeguards.

Dependency installation, updates, lockfile resolution, and private-package access remain user-only. This includes `pnpm install`, `pnpm add`, `pnpm update`, `pnpm dlx`, `uv sync`, `uv add`, `uv remove`, `uv tool`, `uv pip`, `uv python install`, `uvx`, and `uv run` without `--no-sync`. Do not invoke these indirectly through `make`, `invoke`, package scripts, aliases, shell functions, or other wrappers.

When the workflow requires one of these commands:

1. Complete all work that does not require it.
2. Give the user the exact command and working directory.
3. Ask the user to run it and share the result.
4. Treat the corresponding validation or setup step as pending until the user supplies that result.

Commands that are already installed, do not invoke `pnpm` or `uv`, and cannot access the private registry may still be used directly when appropriate.
