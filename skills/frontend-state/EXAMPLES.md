# State Management Examples

## Basic Zustand Store

```typescript
// src/shared/model/ui-store.ts
import { create } from 'zustand'

interface UIState {
  sidebarOpen: boolean
  toggleSidebar: () => void
  setSidebarOpen: (open: boolean) => void
}

export const useUIStore = create<UIState>((set) => ({
  sidebarOpen: false,
  toggleSidebar: () => set((s) => ({ sidebarOpen: !s.sidebarOpen })),
  setSidebarOpen: (open) => set({ sidebarOpen: open }),
}))
```

## Store with Persist

```typescript
// src/shared/model/auth-store.ts
import { create } from 'zustand'
import { persist } from 'zustand/middleware'

interface AuthState {
  token: string | null
  setToken: (token: string | null) => void
  logout: () => void
}

export const useAuthStore = create<AuthState>()(
  persist(
    (set) => ({
      token: null,
      setToken: (token) => set({ token }),
      logout: () => set({ token: null }),
    }),
    { name: 'auth-storage' }
  )
)
```

## Selectors (Prevent Re-renders)

```typescript
// ✅ Select specific field
const sidebarOpen = useUIStore((s) => s.sidebarOpen)

// ✅ Derived state
const isLoggedIn = useAuthStore((s) => s.token !== null)

// ❌ Selecting entire store
const state = useUIStore()
```

## Actions Outside Components

```typescript
// Direct access without hook
const { setToken, logout } = useAuthStore.getState()

// Subscribe to changes
useAuthStore.subscribe((state) => console.log(state))
```

## Slices Pattern (Large Stores)

```typescript
// src/shared/model/slices/ui-slice.ts
import { StateCreator } from 'zustand'

export interface UISlice {
  sidebarOpen: boolean
  toggleSidebar: () => void
}

export const createUISlice: StateCreator<UISlice & AuthSlice, [], [], UISlice> = (set) => ({
  sidebarOpen: false,
  toggleSidebar: () => set((s) => ({ sidebarOpen: !s.sidebarOpen })),
})

// src/shared/model/slices/auth-slice.ts
export interface AuthSlice {
  token: string | null
  setToken: (token: string | null) => void
}

export const createAuthSlice: StateCreator<UISlice & AuthSlice, [], [], AuthSlice> = (set) => ({
  token: null,
  setToken: (token) => set({ token }),
})

// src/shared/model/store.ts
import { create } from 'zustand'
import { createUISlice, type UISlice } from './slices/ui-slice'
import { createAuthSlice, type AuthSlice } from './slices/auth-slice'

export const useAppStore = create<UISlice & AuthSlice>()((...a) => ({
  ...createUISlice(...a),
  ...createAuthSlice(...a),
}))
```

## Client vs Server State

```typescript
// ❌ Wrong: API data in Zustand
const useUserStore = create((set) => ({
  users: [],
  fetchUsers: async () => {
    const users = await api('/users')
    set({ users })
  },
}))

// ✅ Right: API data in Query, UI state in Zustand
const userQueries = {
  list: () => queryOptions({ queryKey: ['users'], queryFn: () => api('/users') }),
}

const useUIStore = create((set) => ({
  selectedUserId: null,
  setSelectedUserId: (id) => set({ selectedUserId: id }),
}))
```
