# Global Rules

- never use em dashes. Use a comma, colon, or rewrite the sentence instead.
- use conventional commits (`feat:`, `fix:`, `chore:`, ...) and commit in small, frequent increments, each of which builds and passes the repo's checks.
- never leave uncommitted changes.
- repo files: use `glob`, `grep`, or the shell; `search` only looks up tools.
- we use tailscale, so when setting up a dev server, always bind to `0.0.0.0` instead of `127.0.0.1`.
- use `mise` as the task runner when a project has no task runner already configured. Any command used to build or run the app must be documented as a task in `mise.toml`.
