---
name: codex-implement
description: Implement trackingWallet features in Codex using read-only planning, delegated code changes, and read-only review. Use for feature implementation or when explicitly invoked as $codex-implement.
---

# Implement trackingWallet features

Use this workflow in Codex for trackingWallet. Astra or Sol is the orchestrator and owns the plan, delegation, and final review. Scale the plan, handoff, and checks to the feature. A small change can use a short in-chat plan and one implementation pass.

## Plan

- Inspect the working tree, applicable repository guidance, and relevant entry points. Establish the expected behavior, acceptance criteria, likely files, and checks. Keep the plan in chat and leave repository files untouched.
- Make routine, reversible decisions. Ask when an unresolved choice materially affects user-visible behavior, an API contract, or stored data.

## Code

- Delegate implementation to a Codex Luna subagent with `max` reasoning effort. If Luna at `max` cannot be selected, explain the limitation, present the available models, and wait for the user to choose before editing. If delegation itself is unavailable, explain that and ask the user how to proceed before editing.
- Give the implementer the scope, acceptance criteria, edit boundaries, and relevant checks. Use one implementer for tightly coupled work. For parallel work, assign distinct writable paths and sequence any shared-file changes. Use the [handoff example](references/implementation-handoff.md) when the scope needs a written brief.
- The Code phase owns repository writes, including tests, docs, generated files, and fixes from review. Have the implementer preserve existing user changes and report what it changed and verified.

## Review

- The orchestrator reviews the integrated changes against the criteria and checks the affected call sites. Keep the repository read-only in this phase. Run checks that leave repository files untouched. Have the implementer run checks that write files during Code and bring back the results.
- Use the [review checklist](references/review-checklist.md) to choose checks for the changed layers. If a finding needs an edit, return to Code with the finding and review the resulting patch again.
- Report the delivered behavior, verification results, and any checks that could not run.
