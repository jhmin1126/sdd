# Zod Examples

## Basic Schema

```typescript
import { z } from 'zod'

const UserSchema = z.object({
  id: z.number(),
  name: z.string().min(1),
  email: z.string().email(),
  role: z.enum(['admin', 'user']),
  createdAt: z.coerce.date(),
})

type User = z.infer<typeof UserSchema>
```

## Parsing

```typescript
// Throws ZodError on invalid
const user = UserSchema.parse(data)

// Safe parse
const result = UserSchema.safeParse(data)
if (!result.success) console.log(result.error.issues)
```

## Modifiers

```typescript
z.string().optional()         // string | undefined
z.string().nullable()         // string | null
z.string().default('guest')   // defaults if undefined
z.string().transform((s) => s.toLowerCase())
z.string().refine((s) => s.includes('@'), { message: 'Invalid' })
```

## Arrays & Objects

```typescript
z.array(z.string()).nonempty()
z.object({ name: z.string() }).strict()  // no extra keys
z.record(z.string(), z.number())         // Record<string, number>
```

## Request/Response Types

```typescript
// Omit server fields
const CreateUserRequest = UserSchema.omit({ id: true, createdAt: true })

// Partial for updates
const UpdateUserRequest = UserSchema.partial().omit({ id: true })

// Pick subset
const UserPreview = UserSchema.pick({ id: true, name: true })

// Extend
const AdminSchema = UserSchema.extend({ permissions: z.array(z.string()) })
```

## @tanstack/react-form Integration

```typescript
const userSchema = z.object({
  age: z.number().gte(13, 'You must be 13 to make an account'),
})

function App() {
  const form = useForm({
    defaultValues: {
      age: 0,
    },
    validators: {
      onChange: userSchema,
    },
  })
  return (
    <div>
      <form.Field
        name="age"
        children={(field) => {
          return <>{/* ... */}</>
        }}
      />
    </div>
  )
}
```

## Error Handling

```typescript
const result = schema.safeParse(data)
if (!result.success) {
  result.error.format()   // { name: { _errors: ['Required'] } }
  result.error.flatten()  // { fieldErrors: { name: ['Required'] } }
}
```

## API Validation

```typescript
async function getUser(id: number): Promise<User> {
  const res = await fetch(`/api/users/${id}`)
  return UserSchema.parse(await res.json())
}
```
