---
name: devops-docker
description: |
  Docker containerization and multi-stage build patterns.
  Use when user wants to write Dockerfile, docker-compose, optimize image builds, or configure containers.
  Keywords: docker, container, 컨테이너, 도커, Dockerfile, compose, image, 이미지, build, layer
allowed-tools: Read, Grep, Glob, Bash, LS
---

# Docker Patterns

Multi-stage builds. Layer caching. Production-ready containers.

## Principles

1. **Multi-stage builds** — Separate build and runtime stages
2. **Layer caching** — Order commands from least to most changing
3. **Minimal images** — Use slim/alpine base images
4. **Non-root user** — Run as unprivileged user in production
5. **One process per container** — Single responsibility

## File Placement

| What | Where |
|------|-------|
| App Dockerfile | `Dockerfile` |
| Compose file | `docker-compose.yml` |
| Dev compose | `docker-compose.dev.yml` |
| .dockerignore | `.dockerignore` |

## Rules

- Always use `.dockerignore` to exclude unnecessary files
- Pin base image versions (not `latest`)
- Copy dependency files before source code
- Use `COPY --from=builder` for multi-stage
- Set `WORKDIR` before operations
- Combine `RUN` commands to reduce layers
- Use health checks for production

## Layer Order (Best Practice)

```dockerfile
1. Base image
2. System dependencies (apt-get)
3. Create user
4. Set workdir
5. Copy dependency files (requirements.txt, package.json)
6. Install dependencies
7. Copy source code
8. Build (if needed)
9. CMD/ENTRYPOINT
```

---

See [EXAMPLES.md](EXAMPLES.md) for code examples.
