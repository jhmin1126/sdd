---
name: frontend-a11y
description: |
  Web accessibility (a11y) standards and ARIA patterns.
  Use when user wants to ensure accessibility, add ARIA attributes, keyboard navigation, or screen reader support.
  Keywords: a11y, accessibility, 접근성, ARIA, keyboard, focus, screen reader, semantic HTML, 웹접근성
allowed-tools: Read, Grep, Glob, LS
---

# Accessibility (a11y)

Usable by everyone. No exceptions.

## Principles

1. **Semantic HTML first** — `<button>`, `<nav>`, `<main>` before ARIA
2. **Keyboard works** — Everything clickable is focusable and operable
3. **Visible focus** — Never `outline: none` without replacement
4. **Text alternatives** — Images have alt, icons have labels
5. **Color is not enough** — Add icons or text for meaning

## Rules

- Use semantic HTML elements before reaching for ARIA
- Every interactive element must be keyboard accessible
- Focus indicators must always be visible
- Images need appropriate alt text
- Form inputs need associated labels
- Modals must trap focus and close with Escape

## Quick Checks

- [ ] Tab order logical?
- [ ] Focus always visible?
- [ ] Works without mouse?
- [ ] Works without color?

---

See [REFERENCE.md](REFERENCE.md) for element requirements, keyboard patterns, and ARIA examples.
