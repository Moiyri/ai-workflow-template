# AI CLI Project Management

## When To Use
Use this skill when an AI agent is coordinating work across planning, implementation, review, and documentation in a software project.

## Core Files
- `AGENTS.md`: root entry file that points agents to `.ai/`
- `.ai/WORKFLOW.md`: generic workflow contract, roles, and delivery rules
- `.ai/PROJECT.md`: project-specific rules, commands, paths, and constraints
- `.ai/TASKS.md`: active work list and status tracking
- `.ai/tasks/`: one file per active task for detailed handoff, work log, and review notes
- `.ai/DECISIONS.md`: durable tradeoffs and architectural choices
- `.ai/prompts/planner.txt`: planning role prompt
- `.ai/prompts/coder.txt`: implementation role prompt
- `.ai/prompts/reviewer.txt`: review role prompt

## Workflow
1. Read `AGENTS.md` to understand scope, commands, and constraints.
2. Read `.ai/WORKFLOW.md` for the shared workflow contract.
3. Explicitly read the matching role prompt under `.ai/prompts/` before starting work in that role; do not assume prompts are auto-loaded.
4. Tell the user which role you are acting as, which prompt you read, and the main boundary you will respect in that work cycle.
5. Read `.ai/PROJECT.md` for project-specific commands, paths, and operating rules.
6. Read `.ai/TASKS.md` to identify active tasks, dependencies, and `Active Handoffs`.
7. Read the relevant files in `.ai/tasks/` for detailed acceptance, scope, and handoff notes.
8. Read `.ai/DECISIONS.md` to avoid revisiting settled tradeoffs.
9. Use the planner prompt to decompose work, define acceptance, create task files, and prepare handoffs.
10. Use the coder prompt to implement only ready tasks and write back status plus verification.
11. Move completed implementation tasks to `REVIEW`, then use the reviewer prompt before calling work complete.

## Task Boundary
- Use `.ai/TASKS.md` and `.ai/tasks/` for implementation work that changes code, features, runtime behavior, or other executable outcomes.
- Prefer updating `.ai/PROJECT.md` directly for routine project-information changes such as commands, paths, conventions, and constraints.
- Only create a task for `.ai/PROJECT.md`-related work when it directly gates or coordinates implementation work.

## Planner / Coder Handoff
- Planner writes executable summary rows into `.ai/TASKS.md`.
- Planner maintains `Active Handoffs` as the assignment index for parallel work.
- Planner creates or updates one task file per active task in `.ai/tasks/`.
- Planner must never write or edit production code, tests, or other implementation artifacts during planning.
- Planner should tell the user that it is acting only as planner and will not participate in coding for that cycle.
- Coder starts from their own `Active Handoffs` row, changes the task to `DOING`, and implements without expanding scope.
- Coder writes the detailed implementation log and review handoff content into their own task file.
- Coder updates only their own row in `.ai/TASKS.md` with the current status and a short summary note.
- Coder records durable tradeoffs in `.ai/DECISIONS.md` and returns control to planner when reprioritization is needed.

## Reviewer Contract
- Reviewer starts only when a task is marked `REVIEW` or review limitations are explicitly requested.
- Reviewer validates against the handoff row, task file, task acceptance criteria, changed files, and verification notes.
- Reviewer reports findings first, then records a verdict: `Review passed`, `Review changes requested`, or `Review blocked`.
- A task should not move to `DONE` until review passes or review limitations are documented.

## Update Rules
- Update `.ai/TASKS.md` when a task starts, is blocked, completes, or needs a new handoff.
- Update the corresponding file in `.ai/tasks/` whenever detailed task instructions, work log, or review notes change.
- Update `.ai/DECISIONS.md` when a choice is durable, non-obvious, or affects future work.
- Update `.ai/PROJECT.md` when project commands, paths, or operating constraints change.
- Update `.ai/WORKFLOW.md` only when the generic cross-project workflow contract changes.

## Lightweight Operating Standard
- Prefer small, verifiable changes over broad speculative rewrites.
- Keep task descriptions concrete and outcome-oriented.
- Write down assumptions when context is incomplete.
- Treat review as a search for regressions, not a summary exercise.
- Leave enough context that another agent can resume work without re-discovery.

## Done Criteria
- The requested outcome is implemented or clearly scoped.
- Verification is recorded or limitations are explicit.
- Task state is current.
- Important tradeoffs are documented.
