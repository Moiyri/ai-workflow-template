# TASKS.md

## Status Legend
- `TODO`: not started
- `ASSIGNED`: planned and assigned to an owner, but not yet started
- `DOING`: actively in progress
- `REVIEW`: implementation complete and awaiting validation
- `BLOCKED`: waiting on a dependency or decision
- `DONE`: completed, reviewed, and accepted

## Coordination Rules
- Planner owns task breakdown, priority, dependencies, and acceptance criteria.
- Planner assigns one owner and one bounded scope per active implementation task.
- Coder owns implementation status, verification notes, and blocker reporting for their assigned tasks.
- Reviewer owns findings, verdict, and residual risk reporting for `REVIEW` tasks.
- `.ai/PROJECT.md` is the source of truth for project-specific rules and commands.
- Routine `.ai/PROJECT.md` information updates should usually be made directly without creating a tracked task.
- Use `.ai/TASKS.md` only when the work affects code, features, runtime behavior, or other implementation that needs execution and verification.
- Use `.ai/TASKS.md` as the shared summary and `.ai/tasks/T-###.md` as the detailed per-task workspace.
- Update `Active Handoffs` whenever the active task set or constraints change.
- Planner edits `Active Handoffs`, task ordering, dependencies, acceptance summaries, `Owner`, and `Scope`.
- Coders edit only their own task row plus their own task file under `.ai/tasks/`.
- Reviewers edit only `REVIEW` rows plus the corresponding task files they are reviewing.
- Do not leave `DOING` tasks without a note explaining the latest state.
- Avoid bulk reformatting or reordering this file while multiple coders are active.
- Do not mark a task `DONE` until reviewer has accepted it or review limits are explicitly documented.

## Review Contract
- When coder moves a task to `REVIEW`, the task file must include:
  - `Ready for review`
  - `Files changed`
  - `What was done`
  - `Verification run`
  - `Known limits`
  - `Next recommended step`
- Reviewer must record one of these outcomes in the task file and mirror a short note in `.ai/TASKS.md`:
  - `Review passed`
  - `Review changes requested`
  - `Review blocked`

## Active Handoffs
| Handoff | Task ID | To | Status | Scope | Task File | Last Updated |
| --- | --- | --- | --- | --- | --- | --- |
| _none_ | _none_ | _none_ | _none_ | _none_ | _none_ | _none_ |

## Current Priorities
| ID | Status | Task | Depends On | Owner | Scope | Task File | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| _none_ | _none_ | _none_ | _none_ | _none_ | _none_ | _none_ | Create tasks only when work affects code, behavior, or other implementation that needs execution and verification. |

## Backlog
- [TODO] Add project-specific prompts if generic prompts are not enough.
- [TODO] Define review and release checklist.
- [TODO] Add test and deployment conventions.

## Done
- [DONE] Initialized the AI workflow project template.
