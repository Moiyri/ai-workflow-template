# .ai/PROJECT.md Example

## Purpose
This file contains project-specific rules and context for AI-assisted work.

## Project Overview
- Project name: `meeting-brief-cli`
- Goal: Turn meeting transcripts into short, structured briefs for internal teams.
- Primary users: Operations, product managers, and team leads.
- Non-goals:
  - Real-time speech recognition
  - Multi-tenant SaaS features
  - External customer-facing UI in the first release

## Technical Context
- Stack: Python 3.12, Typer CLI, OpenAI API, pytest
- Runtime / platform: macOS and Linux developer machines, GitHub Actions CI
- Key dependencies:
  - `typer` for CLI entrypoints
  - `pydantic` for request and config validation
  - `openai` for model inference
  - `pytest` for tests

## Commands
- Install: `uv sync`
- Run: `uv run python -m meeting_brief_cli --help`
- Test: `uv run pytest`
- Lint / format: `uv run ruff check . && uv run ruff format .`
- Build / release: `uv build`

## Key Paths
- Source: `src/meeting_brief_cli`
- Tests: `tests`
- Docs: `docs`
- Scripts / tooling: `scripts`
- Config / infra: `.github`, `pyproject.toml`

## Project Rules
- Coding conventions:
  - Prefer small, composable modules.
  - Keep CLI parsing separate from API orchestration.
  - New config values must be validated through typed models.
- Review expectations:
  - Any behavior change must include either a test or an explicit verification limitation.
  - Reviewer should check prompt changes for regression risk, not only syntax.
- Deployment or release constraints:
  - Releases are cut from tagged commits only.
  - CLI flags must remain backward compatible unless owner explicitly approves a breaking change.
- Security / privacy constraints:
  - Do not commit transcripts, prompts with customer data, or API keys.
  - Logs must not print raw transcript content by default.
- Performance or reliability constraints:
  - A single transcript summary request should complete within 30 seconds for typical input size.
  - Failed API requests must return actionable error messages instead of raw stack traces.

## Working Notes
- Current priorities:
  - Improve transcript chunking quality
  - Add `--dry-run` support for prompt inspection
  - Stabilize CI test runtime
- Known risks:
  - Prompt output quality varies with transcript cleanliness
  - Very long transcripts may still exceed context limits if chunking is misconfigured
- External dependencies or blockers:
  - Final prompt wording depends on operations team review
