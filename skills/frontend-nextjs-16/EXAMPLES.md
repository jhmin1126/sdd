# Next.js 16 Examples

## Async params/searchParams

```tsx
// ✅ Next.js 16+
export default async function Page({
  params,
  searchParams,
}: {
  params: Promise<{ slug: string }>
  searchParams: Promise<{ q?: string }>
}) {
  const { slug } = await params
  const { q } = await searchParams
  return <h1>{slug}</h1>
}

// ❌ Next.js 15 (NO LONGER WORKS)
export default function Page({ params }: { params: { slug: string } }) {
  return <h1>{params.slug}</h1> // Error!
}
```

## proxy.ts (replaces middleware.ts)

```ts
// proxy.ts (root level)
import { NextResponse, NextRequest } from 'next/server'

export function proxy(request: NextRequest) {
  if (!request.cookies.get('session')) {
    return NextResponse.redirect(new URL('/login', request.url))
  }
  return NextResponse.next()
}

export const config = {
  matcher: ['/dashboard/:path*'],
}
```

## "use cache" Directive

```tsx
// Page-level caching
'use cache'

export default async function Page() {
  const data = await fetch('/api/data')
  return <div>{data}</div>
}

// Function-level caching
import { cacheLife, cacheTag } from 'next/cache'

async function getProducts() {
  'use cache'
  cacheLife('hours')
  cacheTag('products')
  return await db.products.findMany()
}
```

## Cache Invalidation

```ts
'use server'
import { updateTag, revalidateTag } from 'next/cache'

// Immediate (read-your-writes)
export async function updateProduct(id: string) {
  await db.products.update(id)
  updateTag('products') // User sees change immediately
}

// Background revalidation
export async function refreshCatalog() {
  revalidateTag('products', 'max') // Stale-while-revalidate
}
```

## React Compiler + View Transitions

```ts
// next.config.ts
import type { NextConfig } from 'next'

const nextConfig: NextConfig = {
  reactCompiler: true,
  // viewTransition: true, // Optional: for animated transitions
}

export default nextConfig
```

## Layout with Async params

```tsx
// app/[locale]/layout.tsx
export default async function Layout({
  children,
  params,
}: {
  children: React.ReactNode
  params: Promise<{ locale: string }>
}) {
  const { locale } = await params
  return <html lang={locale}><body>{children}</body></html>
}
```

## Turbopack Config

```ts
// next.config.ts
const nextConfig: NextConfig = {
  turbopack: {
    resolveAlias: {
      fs: { browser: './empty.ts' }, // For client-side compatibility
    },
  },
}
```

## Type Helpers (generateStaticParams)

```tsx
// Use PageProps helper for type safety
export default async function Page(props: PageProps<'/blog/[slug]'>) {
  const { slug } = await props.params
  return <h1>{slug}</h1>
}

// Run `npx next typegen` to generate types
```
