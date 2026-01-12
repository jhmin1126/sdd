# TanStack React Form + Zod Examples
## Basic Setup
```typescript
import { useForm } from '@tanstack/react-form'
import { z } from 'zod'
// ✅ v1+: @tanstack/zod-form-adapter 불필요

const UserSchema = z.object({
  name: z.string().min(1, 'Required'),
  email: z.string().email(),
  age: z.coerce.number().gte(18),
})

function UserForm() {
  const form = useForm({
    defaultValues: { name: '', email: '', age: 0 },
    validators: { onChange: UserSchema },
    onSubmit: async ({ value }) => await api.create(value),
  })

  return (
    <form onSubmit={(e) => { e.preventDefault(); form.handleSubmit() }}>
      {/* fields */}
    </form>
  )
}
```
## Field + Error Display
```tsx
import type { AnyFieldApi } from '@tanstack/react-form'

// Zod 에러는 { message: string } 객체
function FieldError({ field }: { field: AnyFieldApi }) {
  return field.state.meta.isTouched && !field.state.meta.isValid ? (
    <span className="error">
      {field.state.meta.errors.map((e) => e.message).join(', ')}
    </span>
  ) : null
}

<form.Field
  name="email"
  children={(field) => (
    <div>
      <input
        value={field.state.value}
        onChange={(e) => field.handleChange(e.target.value)}
        onBlur={field.handleBlur}
      />
      <FieldError field={field} />
    </div>
  )}
/>
```
## Validation Timing
```typescript
const form = useForm({
  validators: {
    onChange: Schema,                    // 실시간
    onBlur: Schema,                      // blur 시
    onSubmit: ({ value }) => {           // cross-field 검증
      if (value.password !== value.confirm) {
        return { fields: { confirm: 'Not match' } }
      }
    },
  },
})

// Field-level async
<form.Field
  name="username"
  validators={{
    onBlurAsync: async ({ value }) => {
      const taken = await checkUsername(value)
      return taken ? 'Already taken' : undefined
    },
  }}
/>
```
## Submit Button
```tsx
<form.Subscribe
  selector={(state) => [state.canSubmit, state.isSubmitting]}
  children={([canSubmit, isSubmitting]) => (
    <button type="submit" disabled={!canSubmit}>
      {isSubmitting ? 'Saving...' : 'Submit'}
    </button>
  )}
/>
```
## Array Fields
```tsx
<form.Field
  name="items"
  mode="array"
  children={(arr) => (
    <>
      {arr.state.value.map((_, i) => (
        <form.Field
          key={i}
          name={`items[${i}].name`}
          children={(field) => (
            <>
              <input
                value={field.state.value}
                onChange={(e) => field.handleChange(e.target.value)}
              />
              <button type="button" onClick={() => arr.removeValue(i)}>X</button>
            </>
          )}
        />
      ))}
      <button type="button" onClick={() => arr.pushValue({ name: '' })}>
        Add
      </button>
    </>
  )}
/>
```
