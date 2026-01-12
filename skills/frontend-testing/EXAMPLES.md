# Testing Examples

## Basic Component Test

```typescript
// user-card.test.tsx
import { render, screen } from '@testing-library/react'
import { UserCard } from './user-card'

describe('UserCard', () => {
  it('renders user name', () => {
    render(<UserCard user={{ id: 1, name: 'John' }} />)
    expect(screen.getByText('John')).toBeInTheDocument()
  })
})
```

## User Interactions

```typescript
import { render, screen } from '@testing-library/react'
import userEvent from '@testing-library/user-event'

it('calls onSubmit when form submitted', async () => {
  const user = userEvent.setup()
  const onSubmit = vi.fn()

  render(<LoginForm onSubmit={onSubmit} />)
  
  await user.type(screen.getByLabelText('Email'), 'test@example.com')
  await user.type(screen.getByLabelText('Password'), 'password')
  await user.click(screen.getByRole('button', { name: 'Login' }))

  expect(onSubmit).toHaveBeenCalledWith({
    email: 'test@example.com',
    password: 'password',
  })
})
```

## Async Testing

```typescript
it('loads and displays user', async () => {
  render(<UserProfile id={1} />)
  
  // Wait for async content
  expect(await screen.findByText('John')).toBeInTheDocument()
})
```

## Mocking API

```typescript
import { http, HttpResponse } from 'msw'
import { server } from '@/shared/lib/test/server'

it('displays error on API failure', async () => {
  server.use(
    http.get('/api/user', () => HttpResponse.json(null, { status: 500 }))
  )

  render(<UserProfile id={1} />)
  
  expect(await screen.findByText('Error loading user')).toBeInTheDocument()
})
```

## Testing Hooks

```typescript
import { renderHook, act } from '@testing-library/react'
import { useCounter } from './use-counter'

it('increments counter', () => {
  const { result } = renderHook(() => useCounter())
  
  act(() => result.current.increment())
  
  expect(result.current.count).toBe(1)
})
```

## Query Priorities

```typescript
// ✅ Accessible queries (preferred)
screen.getByRole('button', { name: 'Submit' })
screen.getByLabelText('Email')
screen.getByText('Welcome')

// ⚠️ Fallback
screen.getByTestId('custom-element')
```
