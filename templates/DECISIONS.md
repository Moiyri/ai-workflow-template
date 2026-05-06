# DECISIONS.md

## How To Use
Record decisions here when they are durable, non-obvious, or likely to affect future work.

## Decision Template
### D-0001: <title>
- Date: YYYY-MM-DD
- Status: proposed | accepted | superseded
- Context: <what problem or constraint exists?>
- Decision: <what was decided?>
- Consequences: <what becomes easier, harder, or riskier?>
- Alternatives considered: <what else was considered?>

## Log
### D-0000: Adopt a lightweight AI workflow structure
- Date: 2026-05-06
- Status: accepted
- Context: The project needs a reusable AI-first operating structure with minimal setup cost.
- Decision: Use `AGENTS.md` as the generic workflow contract, `PROJECT.md` for project-specific context, plus `TASKS.md`, `DECISIONS.md`, role prompts, and a bootstrap script as the default workflow kit.
- Consequences: New projects can start quickly without rewriting the workflow contract, while project-specific rules stay isolated in one file.
- Alternatives considered: Ad hoc notes only, or a heavier ADR / PM framework from the start.
