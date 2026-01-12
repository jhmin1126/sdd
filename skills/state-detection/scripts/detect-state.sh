#!/bin/bash
# SDD State Detection - Check spec-kit initialization and workflow phase
# Usage: bash detect-state.sh [--json]

set -e

# Try spec-kit's built-in check first
if [ -f ".specify/scripts/bash/check-prerequisites.sh" ]; then
  .specify/scripts/bash/check-prerequisites.sh "$@" 2>/dev/null && exit 0
fi

# Manual detection fallback
SPECKIT_INIT=$(test -d ".specify" && echo "true" || echo "false")
HAS_CONSTITUTION=$(test -f ".specify/memory/constitution.md" && echo "true" || echo "false")

# Find active spec directory (latest)
SPEC_DIR=$(ls -d .specify/specs/*/ 2>/dev/null | sort | tail -1)

# Check artifacts
HAS_SPEC=$(test -f "${SPEC_DIR}spec.md" && echo "true" || echo "false")
HAS_PLAN=$(test -f "${SPEC_DIR}plan.md" && echo "true" || echo "false")
HAS_TASKS=$(test -f "${SPEC_DIR}tasks.md" && echo "true" || echo "false")

# Task progress
TASKS_COMPLETED=$(grep -c "\- \[X\]" "${SPEC_DIR}tasks.md" 2>/dev/null || echo "0")
TASKS_REMAINING=$(grep -c "\- \[ \]" "${SPEC_DIR}tasks.md" 2>/dev/null || echo "0")

# Spec-kit commands available?
SPECKIT_COMMANDS=$(ls .claude/commands/speckit.*.md 1>/dev/null 2>&1 && echo "true" || echo "false")

# Output
if [ "$1" = "--json" ]; then
  cat <<EOF
{
  "initialized": $SPECKIT_INIT,
  "has_constitution": $HAS_CONSTITUTION,
  "spec_dir": "$SPEC_DIR",
  "has_spec": $HAS_SPEC,
  "has_plan": $HAS_PLAN,
  "has_tasks": $HAS_TASKS,
  "tasks_completed": $TASKS_COMPLETED,
  "tasks_remaining": $TASKS_REMAINING,
  "speckit_commands": $SPECKIT_COMMANDS
}
EOF
else
  echo "SPECKIT_INIT=$SPECKIT_INIT"
  echo "HAS_CONSTITUTION=$HAS_CONSTITUTION"
  echo "SPEC_DIR=$SPEC_DIR"
  echo "HAS_SPEC=$HAS_SPEC"
  echo "HAS_PLAN=$HAS_PLAN"
  echo "HAS_TASKS=$HAS_TASKS"
  echo "TASKS_COMPLETED=$TASKS_COMPLETED"
  echo "TASKS_REMAINING=$TASKS_REMAINING"
  echo "SPECKIT_COMMANDS=$SPECKIT_COMMANDS"
fi
