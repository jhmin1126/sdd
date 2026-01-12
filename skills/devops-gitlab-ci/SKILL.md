---
name: devops-gitlab-ci
description: |
  GitLab CI/CD pipeline configuration and deployment automation.
  Use when user wants to write .gitlab-ci.yml, configure jobs, stages, caching, artifacts, or deployments.
  Keywords: gitlab, CI/CD, pipeline, 파이프라인, 배포, deploy, jobs, stages, runner, 자동화
allowed-tools: Read, Grep, Glob, Bash, LS
---

# GitLab CI/CD Patterns

Pipeline stages. Caching. Docker builds. Environment deployments.

## Principles

1. **Stage separation** — test → build → deploy
2. **Fail fast** — Run quick checks first
3. **Cache dependencies** — Speed up repeated builds
4. **Use rules** — Control when jobs run
5. **Environment-specific deploys** — staging vs production

## File Placement

| What | Where |
|------|-------|
| Pipeline config | `.gitlab-ci.yml` |
| Job templates | `.gitlab/ci/*.yml` |

## Rules

- Define `stages` in order of execution
- Use `cache` for dependencies (node_modules, .venv)
- Use `artifacts` for build outputs between jobs
- Use `rules` instead of deprecated `only/except`
- Set `interruptible: true` for cancellable jobs
- Use `needs` for DAG (parallel execution)
- Protect production deploy with `when: manual`

## Common Variables

```yaml
CI_COMMIT_REF_NAME    # Branch or tag name
CI_COMMIT_SHA         # Full commit SHA
CI_PIPELINE_ID        # Pipeline ID
CI_REGISTRY_IMAGE     # Container registry path
CI_ENVIRONMENT_NAME   # Deployment environment
```

---

See [EXAMPLES.md](EXAMPLES.md) for code examples.
