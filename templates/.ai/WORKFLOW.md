# WORKFLOW.md

## Purpose
This project uses AI agents to plan, implement, review, and document work.

## Template Scope
- `.ai/WORKFLOW.md` is the shared workflow contract across projects.
- Keep this file generic whenever possible.
- Put project-specific rules, commands, paths, constraints, and conventions in `.ai/PROJECT.md`.

## Roles
- Planner: turns requests into scoped tasks, dependencies, risks, and acceptance criteria.
- Coder: implements the smallest complete change that satisfies the request.
- Reviewer: checks correctness, regressions, edge cases, and missing verification.
- Owner: sets priorities, approves tradeoffs, and defines done.

## Prompt Loading Rule
- Agents must not assume `.ai/prompts/` is loaded automatically by the CLI or host environment.
- Before starting work in any role, explicitly read the matching prompt file:
  - Planner -> `.ai/prompts/planner.txt`
  - Coder -> `.ai/prompts/coder.txt`
  - Reviewer -> `.ai/prompts/reviewer.txt`
- If an agent switches roles in the same session, it must re-read the prompt for the new role before continuing.
- At the start of each role-specific work cycle, the agent should tell the user which role it is acting as, which prompt it read, and the key boundary it will respect.

## Planner / Coder Boundary
- Planner owns decomposition, prioritization, sequencing, and acceptance criteria.
- Planner assigns each active implementation task a bounded owner and scope.
- Coder owns implementation, local verification, and delivery notes for ready tasks.
- Planner must never write, edit, or propose direct production-code changes as part of planning.
- Planner must tell the user that it is acting only as planner and will not participate in coding for that work cycle.
- Coder does not expand scope or silently redefine acceptance criteria.
- Both agents must read `.ai/DECISIONS.md` before reopening settled tradeoffs.

## Reviewer Boundary
- Reviewer owns validation and release confidence for completed implementation work.
- Reviewer checks the implementation against the assigned handoff row, task file, task `Acceptance`, `.ai/DECISIONS.md`, and recorded verification notes.
- Reviewer reports concrete findings with severity and file references.
- Reviewer does not silently change scope, rewrite the plan, or implement features as part of review.
- If no issues are found, reviewer states that explicitly and records residual risks or testing gaps.

## Working Rules
1. Read the role-matching prompt in `.ai/prompts/` before starting significant work; do not assume it is already in memory.
2. Tell the user which role you are acting as and the main boundary you will respect before doing substantial work.
3. Read `.ai/PROJECT.md`, `.ai/TASKS.md`, the assigned task file in `.ai/tasks/`, and `.ai/DECISIONS.md` before starting significant work.
4. Prefer small, testable, reversible changes.
5. Use `.ai/TASKS.md` only for code, feature, behavior, or other implementation work that needs execution tracking.
6. Prefer updating `.ai/PROJECT.md` directly for project-information changes such as commands, paths, conventions, or constraints; do not create a task unless the change drives real implementation work.
7. Update `.ai/TASKS.md` when tracked implementation work changes status or scope.
8. Record durable tradeoffs and architectural choices in `.ai/DECISIONS.md`.
9. Do not overwrite user-authored content without explicit confirmation.
10. Include verification commands and known risks in final delivery notes.

## Collaboration Loop
1. Planner reads the request plus `AGENTS.md`, `.ai/WORKFLOW.md`, `.ai/prompts/planner.txt`, `.ai/PROJECT.md`, `.ai/TASKS.md`, and `.ai/DECISIONS.md`, then tells the user it is acting only as planner.
2. Planner converts the request into concrete tasks in `.ai/TASKS.md` and creates or updates one task file per active task under `.ai/tasks/`.
3. Planner fills the `Active Handoffs` section in `.ai/TASKS.md`, assigning distinct owners and scopes for parallel work.
4. Each coder reads `.ai/prompts/coder.txt`, announces that it is acting as coder, then reads the handoff row addressed to them plus the corresponding task file and changes the selected task to `DOING`.
5. Coders write implementation notes in their own task files and keep their own task row in `.ai/TASKS.md` in sync.
6. Coder moves completed implementation work to `REVIEW` and fills the review handoff fields in the task file.
7. Coder records durable tradeoffs in `.ai/DECISIONS.md` when implementation reveals a non-obvious choice.
8. Reviewer reads `.ai/prompts/reviewer.txt`, announces that it is acting as reviewer, then reads the task row, task file, acceptance criteria, changed files, and verification notes and records findings or approval.
9. If review finds issues, the task returns to `DOING` or `BLOCKED` with explicit notes in the same task file and summary row.
10. If review passes, the task changes to `DONE` and planner prepares the next handoff.

## Parallel Write Ownership
- Planner owns `Active Handoffs`, task ordering, dependencies, acceptance summaries, `Owner`, and `Scope`.
- Coders update only their own task row in `.ai/TASKS.md` plus their own file under `.ai/tasks/`.
- Reviewers update only `REVIEW` task rows plus the corresponding task files they are reviewing.
- Do not bulk reformat or reorder `.ai/TASKS.md` while multiple coders are active.
- If parallel work is needed, split it into separate task files with non-overlapping scopes before implementation begins.

## TASKS.md Contract
- Every active task must have an `ID`, `Status`, `Task`, `Depends On`, `Owner`, `Scope`, `Task File`, and `Notes`.
- `Active Handoffs` is the planner-maintained index of work currently assigned across agents.
- Detailed acceptance criteria, constraints, and review handoff content live in per-task files under `.ai/tasks/`.
- `REVIEW` tasks must include enough verification and implementation context in the task file for reviewer handoff.
- `.ai/TASKS.md` is for implementation work, not for routine updates to `.ai/PROJECT.md` or other project-information maintenance.
- Tasks should be small enough that a coder can finish them in one focused pass.
- If a task is blocked, the blocker must be explicit enough for planner or owner action.

## Status Rules
- `TODO`: not started and not yet assigned for implementation
- `ASSIGNED`: planned and assigned to an owner, but not yet started
- `DOING`: actively being implemented by the coder
- `REVIEW`: implementation is complete and ready for reviewer validation
- `BLOCKED`: waiting on a dependency, clarification, or decision
- `DONE`: implemented, reviewed, and accepted, or completed with review limits clearly stated

## Project-Specific Context
- `.ai/PROJECT.md` is the source of truth for project-specific goals, commands, paths, constraints, and conventions.
- If `.ai/PROJECT.md` conflicts with generic workflow guidance here, follow `.ai/PROJECT.md` for project behavior and update `.ai/DECISIONS.md` if the tradeoff is durable.

## Definition Of Done
- Request requirements are implemented or clearly scoped.
- Project-specific constraints from `.ai/PROJECT.md` are respected.
- Relevant tests or checks are run, or verification limits are stated.
- Reviewer has either accepted the work or any review limitations are explicit.
- `.ai/TASKS.md` and the corresponding task files reflect the latest task state and active handoffs.
- Any non-obvious decisions are captured in `.ai/DECISIONS.md`.
