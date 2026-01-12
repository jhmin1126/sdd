# Accessibility Reference

## Element Requirements

| Element | Requirement |
|---------|-------------|
| Images | `alt=""` (decorative) or descriptive text |
| Buttons/Icon buttons | Text content or `aria-label` |
| Links | Descriptive text, not "click here" |
| Forms | `<label>` or `aria-label` |
| Modals | Focus trap, `Escape` closes, restore focus |
| Tables | `<th>` with `scope`, `<caption>` if needed |
| Headings | Logical hierarchy (h1 → h2 → h3) |

## Keyboard Navigation

| Key | Action |
|-----|--------|
| `Tab` / `Shift+Tab` | Navigate focusables |
| `Enter` / `Space` | Activate button/link |
| `Escape` | Close modal/dropdown |
| `Arrow keys` | Navigate within component (tabs, menus) |

## ARIA Patterns

### Expandable Button
```tsx
<button 
  aria-expanded={isOpen} 
  aria-controls="menu-id"
>
  Menu
</button>
<div id="menu-id" hidden={!isOpen}>
  {/* menu content */}
</div>
```

### Icon Button
```tsx
// ✅ Correct
<button aria-label="Close dialog">
  <XIcon aria-hidden="true" />
</button>

// ❌ Wrong - no accessible name
<button>
  <XIcon />
</button>
```

### Live Regions
```tsx
// Polite announcements (non-urgent)
<div aria-live="polite" aria-atomic="true">
  {statusMessage}
</div>

// Assertive announcements (urgent)
<div aria-live="assertive" role="alert">
  {errorMessage}
</div>
```

### Modal Dialog
```tsx
<dialog 
  aria-modal="true"
  aria-labelledby="dialog-title"
>
  <h2 id="dialog-title">Confirm Action</h2>
  {/* content */}
</dialog>
```

## Anti-Patterns

```tsx
// ❌ Div as button
<div onClick={handleClick}>Click me</div>

// ✅ Use button
<button onClick={handleClick}>Click me</button>

// ❌ Removing focus outline
button:focus { outline: none; }

// ✅ Custom focus style
button:focus-visible { 
  outline: 2px solid var(--focus-color);
  outline-offset: 2px;
}

// ❌ Empty alt on meaningful image
<img src="chart.png" alt="" />

// ✅ Descriptive alt
<img src="chart.png" alt="Sales increased 25% in Q4" />

// ❌ Vague link text
<a href="/docs">Click here</a>

// ✅ Descriptive link
<a href="/docs">View documentation</a>
```

## Focus Management

### Focus Trap (Modal)
```tsx
import { FocusTrap } from '@radix-ui/react-focus-trap';

function Modal({ children, onClose }) {
  return (
    <FocusTrap>
      <div role="dialog" aria-modal="true">
        {children}
        <button onClick={onClose}>Close</button>
      </div>
    </FocusTrap>
  );
}
```

### Restore Focus
```tsx
function useRestoreFocus() {
  const triggerRef = useRef<HTMLElement | null>(null);
  
  const saveFocus = () => {
    triggerRef.current = document.activeElement as HTMLElement;
  };
  
  const restoreFocus = () => {
    triggerRef.current?.focus();
  };
  
  return { saveFocus, restoreFocus };
}
```

## Testing Checklist

- [ ] Screen reader announces content correctly
- [ ] All functionality available via keyboard
- [ ] Focus order matches visual order
- [ ] Color contrast meets WCAG AA (4.5:1 text, 3:1 UI)
- [ ] Touch targets are at least 44x44px
- [ ] No content flashes more than 3 times per second
- [ ] Page has unique, descriptive `<title>`
- [ ] Language is set with `lang` attribute
