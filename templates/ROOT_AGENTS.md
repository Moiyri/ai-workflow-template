# Agent Entry

This project keeps its AI workflow files under `.ai/`.

Read in this order before doing significant work:
1. `.ai/WORKFLOW.md`
2. `.ai/PROJECT.md`
3. The role prompt under `.ai/prompts/` that matches your current role
4. `.ai/TASKS.md` when the work affects code, features, runtime behavior, or other implementation details
5. The relevant task file under `.ai/tasks/` for assigned implementation work
6. `.ai/DECISIONS.md`

Rules:
- Keep this root file lightweight. It is only the entrypoint.
- Put project-specific operating rules in `.ai/PROJECT.md`.
- Put workflow protocol and role boundaries in `.ai/WORKFLOW.md`.
- Do not assume prompts are loaded automatically. Read the matching file in `.ai/prompts/` every time you start work as planner, coder, or reviewer.
- Put implementation tracking in `.ai/TASKS.md` and `.ai/tasks/`.
- Put durable technical tradeoffs in `.ai/DECISIONS.md`.
- For CLI-specific alternatives such as `CLAUDE.md`, `GEMINI.md`, or similar, mirror this entrypoint and keep `.ai/` as the single source of truth.
