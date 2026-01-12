---
name: sdd-state-detection
description: |
  SDD workflow state detection and project phase identification.
  Use when user wants to check current workflow phase, find the next step, or verify spec artifacts exist.
  Keywords: state, phase, status, 상태, 단계, progress, workflow, next step, 다음 단계
allowed-tools: Bash, Read, Glob
---

# SDD State Detection

Detect project state to determine current workflow phase.

## Scripts

| Script | Purpose |
|--------|---------|
| `scripts/detect-state.sh` | Spec-kit init status, artifact check, task progress |
| `scripts/detect-project.sh` | Frontend/backend project type detection |

## State → Phase Mapping

| State | Phase | Next Action |
|-------|-------|-------------|
| No .specify/ | INIT | `/sdd:init` |
| No constitution.md | CONSTITUTION | `/speckit.constitution` |
| No spec.md | SPECIFY | `/speckit.specify` |
| No plan.md | PLAN | `/speckit.plan` |
| No tasks.md | TASKS | `/speckit.tasks` |
| tasks_remaining > 0 | IMPLEMENT | `/speckit.implement` |
| All tasks complete | REVIEW | `code-reviewer` agent |
