# tasks/README.md

This directory contains one file per active or reference task.

## Purpose
- Keep `TASKS.md` short and stable during parallel work.
- Move detailed handoff, acceptance, work log, and review notes into per-task files.
- Reduce write conflicts when multiple coders are active at the same time.

## Rules
- Every active task in `TASKS.md` should point to one file in `tasks/`.
- Planner creates the task file and owns the initial acceptance, scope, and handoff.
- Coder updates only the task file they own plus their own summary row in `TASKS.md`.
- Reviewer updates only the task file they are reviewing plus the matching summary row.
- Do not rename task files casually once they are referenced from `TASKS.md`.
- Keep task file names stable, typically `T-###.md`.

## Recommended Flow
1. Planner adds or updates the summary row in `TASKS.md`.
2. Planner creates or updates `tasks/T-###.md` with detailed instructions.
3. Coder reads `TASKS.md` and their assigned task file, then starts work.
4. Coder records progress and review handoff information in the task file.
5. Reviewer records findings and verdict in the same task file.
