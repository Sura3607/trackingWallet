# Review checklist

Use the checks that match the change.

- **Behavior** — Trace the normal entry point and compare observable behavior with the acceptance criteria. Check affected error paths and existing data where relevant.
- **UI** — For shared UI behavior, inspect both desktop and mobile. Check shared stores and translations where the feature uses them.
- **API** — For payload changes, compare the Go handler and models with the TypeScript models and store. Check existing callers for compatibility.
- **Verification** — Review the implementation agent's test results and inspect the final diff. Record a concrete file location, scenario, and impact for each actionable finding. Route fixes back to Code.

From the repository root, run `node .agents/skills/codex-implement/scripts/check-diff.mjs` to check whitespace errors in staged and unstaged tracked changes. Inspect any new untracked files separately. Use the test commands in `AGENTS.md` for behavioral checks and run commands that write repository files during Code.
