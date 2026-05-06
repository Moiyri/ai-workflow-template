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
- `PROJECT.md` is the source of truth for project-specific rules and commands.
- Routine `PROJECT.md` information updates should usually be made directly without creating a tracked task.
- Use `TASKS.md` only when the work affects code, features, runtime behavior, or other implementation that needs execution and verification.
- Use `TASKS.md` as the shared summary and `tasks/T-###.md` as the detailed per-task workspace.
- Update `Active Handoffs` whenever the active task set or constraints change.
- Planner edits `Active Handoffs`, task ordering, dependencies, acceptance summaries, `Owner`, and `Scope`.
- Coders edit only their own task row plus their own task file under `tasks/`.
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
- Reviewer must record one of these outcomes in the task file and mirror a short note in `TASKS.md`:
  - `Review passed`
  - `Review changes requested`
  - `Review blocked`

## Active Handoffs
| Handoff | Task ID | To | Status | Scope | Task File | Last Updated |
| --- | --- | --- | --- | --- | --- | --- |
| H-001 | T-001 | planner | ASSIGNED | `PROJECT.md`, `TASKS.md` | `tasks/T-001.md` | 2026-05-06 |

## Current Priorities
| ID | Status | Task | Depends On | Owner | Scope | Task File | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| T-001 | ASSIGNED | Define project goal and acceptance criteria for upcoming implementation work | none | planner | `PROJECT.md`, `TASKS.md` | `tasks/T-001.md` | Use a task here only because this scoping work directly gates later implementation. |
| T-002 | TODO | Fill `PROJECT.md` project context required for implementation kickoff | T-001 | planner | `PROJECT.md` | `tasks/T-002.md` | Project-info changes normally do not need tasks; this exists only for initial bootstrap. |
| T-003 | TODO | Confirm initial workflow commands and key paths needed by coders | T-001 | planner | `PROJECT.md` | `tasks/T-003.md` | Project-info changes normally do not need tasks; this exists only for initial bootstrap. |

## Backlog
- [TODO] Add project-specific prompts if generic prompts are not enough.
- [TODO] Define review and release checklist.
- [TODO] Add test and deployment conventions.

## Done
- [DONE] Initialized the AI workflow project template.
