# .ai/TASKS.md Example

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
- Planner edits `Active Handoffs`, task ordering, dependencies, `Owner`, and `Scope`.
- Coders edit only their own task row plus their own task file.
- Reviewers edit only `REVIEW` rows plus the matching task files.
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
| H-104 | T-104 | coder-a | DOING | `src/meeting_brief_cli/cli.py`, `tests/test_cli.py` | `.ai/tasks/T-104.md` | 2026-05-06 |
| H-105 | T-105 | coder-b | ASSIGNED | `tests/fixtures/prompts`, `tests/test_prompt_snapshots.py` | `.ai/tasks/T-105.md` | 2026-05-06 |
| H-107 | T-107 | reviewer | REVIEW | `src/meeting_brief_cli/api.py`, `tests/test_api_errors.py` | `.ai/tasks/T-107.md` | 2026-05-06 |

## Current Priorities
| ID | Status | Task | Depends On | Owner | Scope | Task File | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| T-101 | DONE | Define summary output format | none | planner | `docs/brief-format.md` | `.ai/tasks/T-101.md` | Review passed; format includes summary, decisions, action items, and risks. |
| T-102 | DONE | Add transcript chunking configuration | T-101 | coder-a | `src/meeting_brief_cli/chunking.py`, `tests/test_chunking.py` | `.ai/tasks/T-102.md` | Review passed; targeted pytest run completed. |
| T-103 | DONE | Add transcript validation before API call | T-101 | coder-b | `src/meeting_brief_cli/validation.py`, `tests/test_validation.py` | `.ai/tasks/T-103.md` | Review passed; no localization for error messages yet. |
| T-104 | DOING | Add `--dry-run` support to CLI | T-103 | coder-a | `src/meeting_brief_cli/cli.py`, `tests/test_cli.py` | `.ai/tasks/T-104.md` | In progress; task file contains current implementation log. |
| T-105 | ASSIGNED | Add snapshot-style prompt regression test | T-104 | coder-b | `tests/fixtures/prompts`, `tests/test_prompt_snapshots.py` | `.ai/tasks/T-105.md` | Waiting on stable dry-run output shape from T-104. |
| T-106 | BLOCKED | Finalize operations-approved system prompt wording | T-101 | owner | `src/meeting_brief_cli/prompts.py` | `.ai/tasks/T-106.md` | Waiting on operations review scheduled this week. |
| T-107 | REVIEW | Improve API error messages | T-103 | reviewer | `src/meeting_brief_cli/api.py`, `tests/test_api_errors.py` | `.ai/tasks/T-107.md` | Ready for review; see task file for findings context and verification details. |

## Backlog
- [TODO] Add `--output json` mode for automation use cases.
- [TODO] Add telemetry opt-out flag for internal analytics.
- [TODO] Document prompt authoring guidelines in `docs/prompts.md`.

## Done
- [DONE] Initialized the AI workflow template in the repository.
- [DONE] Filled the first version of `.ai/PROJECT.md`.
