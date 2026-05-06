# Agent Entry

This project keeps its AI workflow files under `.ai/`.

Read in this order before doing significant work:
1. `.ai/WORKFLOW.md`
2. `.ai/PROJECT.md`
3. `.ai/TASKS.md` when the work affects code, features, runtime behavior, or other implementation details
4. The relevant task file under `.ai/tasks/` for assigned implementation work
5. `.ai/DECISIONS.md`

Rules:
- Keep this root file lightweight. It is only the entrypoint.
- Put project-specific operating rules in `.ai/PROJECT.md`.
- Put workflow protocol and role boundaries in `.ai/WORKFLOW.md`.
- Put implementation tracking in `.ai/TASKS.md` and `.ai/tasks/`.
- Put durable technical tradeoffs in `.ai/DECISIONS.md`.
- For CLI-specific alternatives such as `CLAUDE.md`, `GEMINI.md`, or similar, mirror this entrypoint and keep `.ai/` as the single source of truth.
