---
name: frontend-form
description: |
  Form management with TanStack React Form and Zod validation.
  Use when user wants to build forms, handle form validation, manage form state, or input handling.
  Keywords: form, 폼, TanStack Form, input, validation, 검증, submit, field, 입력, 양식
allowed-tools: Read, Grep, Glob, LS
---
# Forms with TanStack React Form + Zod
Type-safe. Headless. Fine-grained reactivity.
## Dependencies
```bash
npm install @tanstack/react-form zod
```
| Package | Version | Note |
|---------|---------|------|
| `@tanstack/react-form` | `^1.0.0` | v1+ uses Standard Schema (no adapter needed) |
| `zod` | `^3.24.0` | Standard Schema support |

> ⚠️ `@tanstack/zod-form-adapter`는 v1부터 **불필요**. 삭제해도 됨.
## Principles
1. **Schema-first validation** — Define Zod schema, pass directly to validators
2. **Field-level reactivity** — Only re-render what changes
3. **Validate at the right time** — `onChange` for UX, `onBlur` for performance, `onSubmit` for final check
4. **Headless by design** — Bring your own UI components
5. **Type inference** — Let `defaultValues` + Zod schema drive types
## Rules
- Every form must have a Zod schema for validation
- Zod errors are objects: access via `errors.map(err => err.message)`
- Check `field.state.meta.isTouched && !field.state.meta.isValid` before showing errors
- Use `form.Subscribe` for submit button state (`canSubmit`, `isSubmitting`)
- Always call `field.handleBlur` on blur and `field.handleChange` on change
- Use `mode="array"` for dynamic list fields
## Validation Timing
| Event | When to Use |
|-------|-------------|
| `onChange` | Real-time feedback (default) |
| `onBlur` | Validate after user leaves field |
| `onSubmit` | Final validation, cross-field checks |
| `onChangeAsync` | Debounced API checks |
| `onBlurAsync` | API validation after blur |
## File Placement (FSD)
| What | Where |
|------|-------|
| Form schemas | `features/{feature}/model/` |
| Form components | `features/{feature}/ui/` |
| Reusable form fields | `shared/ui/form-fields/` |
| Form hooks | `features/{feature}/lib/` |
## Naming Convention
```
{Entity}FormSchema    → UserFormSchema
{Entity}Form          → UserForm
use{Entity}Form       → useUserForm
{Field}Input          → EmailInput (reusable)
```

## Additional resources
See [EXAMPLES.md](EXAMPLES.md) for code examples.
