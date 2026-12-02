# Implementation handoff

Use this brief when the implementer needs context beyond a short task message. Omit fields that add no value.

```text
Phase: Code
Task: <expected behavior and entry point>
Acceptance criteria: <observable results and relevant existing behavior>
Context: <relevant files, decisions, and repository guidance>
Writable paths: <files or directories assigned to this implementer>
Verification: <targeted commands and scenarios>
Report: <changed files, checks and results, and any blocker>
```

For a shared UI feature, identify the desktop and mobile entry points. If both clients depend on one store or API contract, coordinate that shared change before assigning separate UI work. Bring any ambiguity that affects acceptance criteria back to the orchestrator before expanding the scope.
