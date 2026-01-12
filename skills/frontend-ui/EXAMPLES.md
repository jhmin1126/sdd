# UI Components Examples

## cn() Utility

```typescript
// src/shared/lib/utils.ts
import { clsx, type ClassValue } from 'clsx'
import { twMerge } from 'tailwind-merge'

export const cn = (...inputs: ClassValue[]) => twMerge(clsx(inputs))

// Usage
cn('px-4 py-2', isActive && 'bg-blue-500', className)
```

## Responsive Design

```tsx
// Mobile-first: base → sm → md → lg → xl
<div className="w-full sm:w-1/2 md:w-1/3 lg:w-1/4" />

// Hide/show
<div className="hidden md:block">Desktop only</div>
<div className="md:hidden">Mobile only</div>

// Responsive text
<h1 className="text-xl md:text-2xl lg:text-4xl">Title</h1>
```

## Dark Mode

```tsx
<div className="bg-white dark:bg-gray-900 text-gray-900 dark:text-gray-100" />
```

## Variants with cva

```typescript
// src/shared/ui/button.tsx
import { cva, type VariantProps } from 'class-variance-authority'

const buttonVariants = cva(
  'inline-flex items-center justify-center rounded-md font-medium',
  {
    variants: {
      variant: {
        default: 'bg-primary text-primary-foreground hover:bg-primary/90',
        outline: 'border border-input hover:bg-accent',
        ghost: 'hover:bg-accent',
      },
      size: {
        sm: 'h-8 px-3 text-sm',
        md: 'h-10 px-4',
        lg: 'h-12 px-6 text-lg',
      },
    },
    defaultVariants: { variant: 'default', size: 'md' },
  }
)

type ButtonProps = React.ButtonHTMLAttributes<HTMLButtonElement> 
  & VariantProps<typeof buttonVariants>

export const Button = ({ className, variant, size, ...props }: ButtonProps) => (
  <button className={cn(buttonVariants({ variant, size }), className)} {...props} />
)
```

## shadcn Composition

```tsx
import { Button } from '@/shared/ui/button'
import { Loader2 } from 'lucide-react'

export const SubmitButton = ({ loading, children, ...props }) => (
  <Button disabled={loading} {...props}>
    {loading && <Loader2 className="mr-2 h-4 w-4 animate-spin" />}
    {children}
  </Button>
)
```

## Conditional Styles

```tsx
// ✅ cn() with conditions
<div className={cn(
  'rounded-lg p-4',
  isError && 'border-red-500 bg-red-50',
  isSuccess && 'border-green-500 bg-green-50',
)} />

// ❌ template literals
<div className={`p-4 ${isError ? 'border-red-500' : ''}`} />
```
