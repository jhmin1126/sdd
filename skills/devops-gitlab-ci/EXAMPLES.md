# GitLab CI Examples

## Basic Pipeline

```yaml
stages:
  - test
  - build
  - deploy

variables:
  DOCKER_IMAGE: $CI_REGISTRY_IMAGE:$CI_COMMIT_SHA

default:
  interruptible: true
```

## Python Test Job

```yaml
test:
  stage: test
  image: python:3.12-slim
  cache:
    key: ${CI_COMMIT_REF_SLUG}-pip
    paths: [.venv/]
  before_script:
    - pip install uv && uv sync --frozen
  script:
    - uv run pytest --cov
    - uv run ruff check .
  rules:
    - if: $CI_PIPELINE_SOURCE == "merge_request_event"
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH
```

## Docker Build Job

```yaml
build:
  stage: build
  image: docker:24
  services: [docker:24-dind]
  before_script:
    - docker login -u $CI_REGISTRY_USER -p $CI_REGISTRY_PASSWORD $CI_REGISTRY
  script:
    - docker build -t $DOCKER_IMAGE .
    - docker push $DOCKER_IMAGE
  rules:
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH
```

## Deploy Jobs

```yaml
deploy:staging:
  stage: deploy
  environment: { name: staging, url: https://staging.example.com }
  script:
    - kubectl set image deployment/app app=$DOCKER_IMAGE
  rules:
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH

deploy:production:
  stage: deploy
  environment: { name: production, url: https://example.com }
  script:
    - kubectl set image deployment/app app=$DOCKER_IMAGE
  rules:
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH
      when: manual
  needs: [deploy:staging]
```

## Node.js with Cache

```yaml
test:frontend:
  stage: test
  image: node:20-alpine
  cache:
    key: ${CI_COMMIT_REF_SLUG}-pnpm
    paths: [node_modules/]
  before_script:
    - corepack enable && pnpm install --frozen-lockfile
  script:
    - pnpm lint && pnpm test && pnpm build
  artifacts:
    paths: [dist/]
    expire_in: 1 hour
```
