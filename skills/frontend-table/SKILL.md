---
name: frontend-table
description: |
  Data tables with TanStack Table and shadcn UI components.
  Use when user wants to build data tables, sorting, filtering, pagination, or column definitions.
  Keywords: table, 테이블, TanStack Table, DataTable, sorting, filtering, pagination, 정렬, 필터
allowed-tools: Read, Grep, Glob, LS
---
# Tables with TanStack Table + shadcn
Headless. Type-safe. Feature-rich.
## Dependencies
```bash
npm install @tanstack/react-table
npx shadcn@latest add table button input dropdown-menu checkbox
```
| Package | Version | Note |
|---------|---------|------|
| `@tanstack/react-table` | `^8.0.0` | Headless table logic |
| `shadcn/ui table` | - | UI 컴포넌트 |
## Principles
1. **Headless 분리** — TanStack은 로직만, shadcn은 UI만
2. **ColumnDef 중심** — 컬럼 정의가 테이블의 모든 것을 결정
3. **필요한 기능만** — 사용할 RowModel만 import (sorting, filtering, pagination)
4. **Controlled State** — 상태를 외부에서 관리해야 URL sync, persist 가능
## Rules
- `columns.tsx`와 `data-table.tsx` 분리
- 컬럼 정의는 `useMemo`로 감싸기
- `flexRender`로 헤더/셀 렌더링
- 정렬/필터/페이지네이션은 각각 별도 state로 관리
## Row Models
| Function | Purpose |
|----------|---------|
| `getCoreRowModel()` | 필수. 기본 row 처리 |
| `getSortedRowModel()` | 클라이언트 정렬 |
| `getFilteredRowModel()` | 클라이언트 필터링 |
| `getPaginationRowModel()` | 클라이언트 페이지네이션 |
## File Placement (FSD)
| What | Where |
|------|-------|
| DataTable 컴포넌트 | `shared/ui/data-table/` |
| Feature별 columns | `features/{feature}/ui/columns.tsx` |
| Feature별 table | `features/{feature}/ui/{entity}-table.tsx` |
## Naming Convention
```
{Entity}Columns      → UserColumns (컬럼 정의)
{Entity}Table        → UserTable (테이블 컴포넌트)
{Entity}TableToolbar → UserTableToolbar (필터/검색 UI)
```

## Additional resources
See [EXAMPLES.md](EXAMPLES.md) for code examples.
