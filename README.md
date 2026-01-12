# SDD Plugin (Spec-Driven Development)

Spec-Driven Development 워크플로우를 위한 Claude Code 플러그인입니다.

## 개요

이 플러그인은 "No spec, no code" 철학을 기반으로 한 구조화된 개발 워크플로우를 제공합니다:

1. **Specification** - 기능 명세 작성 (WHAT & WHY)
2. **Planning** - 구현 계획 수립 (HOW)
3. **Implementation** - 전문 에이전트를 통한 구현
4. **Review** - 코드 리뷰 및 검증

## 설치

### 로컬 개발/테스트

```bash
# 플러그인 디렉토리를 직접 지정하여 Claude Code 실행
claude --plugin-dir ~/project/plugins/sdd
```

### 영구 설치 (user scope)

```bash
# 마켓플레이스 등록 없이 로컬 경로로 설치
# settings.json에 직접 추가
```

`~/.claude/settings.json`에 다음 추가:
```json
{
  "plugins": {
    "sdd": {
      "path": "~/project/plugins/sdd",
      "enabled": true
    }
  }
}
```

## 사용법

### 슬래시 커맨드

| 커맨드 | 설명 |
|--------|------|
| `/sdd:init [project-name] [description]` | 새 SDD 프로젝트 초기화 (frontend/backend/fullstack) |
| `/sdd:dev [feature-name] [description]` | 기능 개발 시작 (spec → plan → implement) |
| `/sdd:commit` | Git 커밋 생성 |

### 기본 워크플로우

```bash
# 1. 프로젝트 초기화
/sdd:init my-app "Description of my application"

# 2. 기능 개발 시작
/sdd:dev user-auth "JWT 기반 사용자 인증 기능"

# 3. 구현 완료 후 커밋
/sdd:commit
```

## 구성요소

### Agents (5개)

| 에이전트 | 역할 |
|----------|------|
| `dev-fe` | Frontend 전문가 (React, Next.js, TypeScript) |
| `dev-be` | Backend 전문가 (FastAPI, SQLAlchemy, Python) |
| `devops` | DevOps 전문가 (Docker, CI/CD, Infrastructure) |
| `code-reviewer` | 코드 리뷰 전문가 (자동 트리거) |
| `spec-kit` | Spec-Kit 커맨드 실행기 |

### Skills (24개)

#### Frontend Skills
- `frontend-init` - Next.js 프로젝트 초기화
- `frontend-structure` - FSD 아키텍처
- `frontend-ui` - shadcn/ui + Tailwind CSS
- `frontend-form` - TanStack Form + Zod
- `frontend-table` - TanStack Table
- `frontend-state` - Zustand 상태관리
- `frontend-api` - API 레이어 패턴
- `frontend-validation` - Zod 스키마 검증
- `frontend-testing` - Vitest + Testing Library
- `frontend-a11y` - 웹 접근성
- `frontend-design` - UI/UX 디자인

#### Backend Skills
- `backend-init` - FastAPI 프로젝트 초기화
- `backend-model` - SQLAlchemy 모델
- `backend-schema` - Pydantic 스키마
- `backend-api` - FastAPI 엔드포인트
- `backend-repository` - Repository 패턴
- `backend-service` - Service 레이어
- `backend-auth` - JWT 인증
- `backend-migration` - Alembic 마이그레이션
- `backend-testing` - pytest 테스트

#### DevOps Skills
- `devops-docker` - Docker/Compose 설정
- `devops-gitlab-ci` - GitLab CI/CD 파이프라인

#### Workflow Skills
- `sdd-router` - SDD 워크플로우 라우팅
- `state-detection` - 프로젝트 상태 감지

## 기술 스택

### Frontend
- Next.js 16, TypeScript 5.9.x
- TailwindCSS, shadcn/ui
- Vitest, @testing-library/react
- TanStack Query, Form, Table
- Zod, ky

### Backend
- FastAPI, Python 3.12+
- SQLAlchemy 2.0 (async), Pydantic v2
- Alembic, pytest-asyncio
- Ruff, MyPy

## 플러그인 구조

```
sdd/
├── .claude-plugin/
│   └── plugin.json          # 플러그인 메타데이터
├── agents/
│   ├── code-reviewer.md     # 자동 코드 리뷰
│   ├── dev-be.md            # Backend 전문가
│   ├── dev-fe.md            # Frontend 전문가
│   ├── devops.md            # DevOps 전문가
│   └── spec-kit.md          # Spec 명령 실행기
├── commands/
│   ├── commit.md            # /sdd:commit
│   ├── dev.md               # /sdd:dev
│   └── init.md              # /sdd:init
├── skills/
│   ├── backend-*/           # 백엔드 스킬들
│   ├── frontend-*/          # 프론트엔드 스킬들
│   ├── devops-*/            # DevOps 스킬들
│   └── ...
└── README.md
```

## 검증 및 테스트

```bash
# 1. 플러그인 로드 테스트
claude --plugin-dir ~/project/plugins/sdd

# 2. 커맨드 확인
/help

# 3. 에이전트 확인
/agents

# 4. 기본 커맨드 테스트
/sdd:init test-project "Test project"
```

## 라이선스

MIT License
