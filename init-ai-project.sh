#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: ./init-ai-project.sh [target_dir] [--force]

Initialize a target directory with the base AI workflow files from this template.

Options:
  --force     Overwrite existing files
  -h, --help  Show this help text
EOF
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/templates"
SKILL_SOURCE="$SCRIPT_DIR/skills/ai-cli-project-management.md"
TARGET_DIR=""
FORCE=0

for arg in "$@"; do
  case "$arg" in
    --force)
      FORCE=1
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      if [[ -z "$TARGET_DIR" ]]; then
        TARGET_DIR="$arg"
      else
        echo "Unexpected argument: $arg" >&2
        usage >&2
        exit 1
      fi
      ;;
  esac
done

TARGET_DIR="${TARGET_DIR:-$(pwd)}"

mkdir -p "$TARGET_DIR/prompts" "$TARGET_DIR/skills" "$TARGET_DIR/tasks"

copy_file() {
  local source_file="$1"
  local target_file="$2"
  local action="create"

  if [[ -e "$target_file" ]]; then
    if [[ "$FORCE" -ne 1 ]]; then
      printf 'skip   %s\n' "$target_file"
      return
    fi
    action="update"
  fi

  cp "$source_file" "$target_file"
  printf '%s %s\n' "$action" "$target_file"
}

copy_file "$TEMPLATE_DIR/AGENTS.md" "$TARGET_DIR/AGENTS.md"
copy_file "$TEMPLATE_DIR/PROJECT.md" "$TARGET_DIR/PROJECT.md"
copy_file "$TEMPLATE_DIR/TASKS.md" "$TARGET_DIR/TASKS.md"
copy_file "$TEMPLATE_DIR/DECISIONS.md" "$TARGET_DIR/DECISIONS.md"
copy_file "$TEMPLATE_DIR/tasks/README.md" "$TARGET_DIR/tasks/README.md"
copy_file "$TEMPLATE_DIR/tasks/TASK_TEMPLATE.md" "$TARGET_DIR/tasks/TASK_TEMPLATE.md"
copy_file "$TEMPLATE_DIR/tasks/T-001.md" "$TARGET_DIR/tasks/T-001.md"
copy_file "$TEMPLATE_DIR/tasks/T-002.md" "$TARGET_DIR/tasks/T-002.md"
copy_file "$TEMPLATE_DIR/tasks/T-003.md" "$TARGET_DIR/tasks/T-003.md"
copy_file "$TEMPLATE_DIR/prompts/planner.txt" "$TARGET_DIR/prompts/planner.txt"
copy_file "$TEMPLATE_DIR/prompts/coder.txt" "$TARGET_DIR/prompts/coder.txt"
copy_file "$TEMPLATE_DIR/prompts/reviewer.txt" "$TARGET_DIR/prompts/reviewer.txt"
copy_file "$SKILL_SOURCE" "$TARGET_DIR/skills/ai-cli-project-management.md"

printf '\nInitialized AI workflow in %s\n' "$TARGET_DIR"
