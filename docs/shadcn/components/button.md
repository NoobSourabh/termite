# Button

> Source: [Button — shadcn/ui](https://ui.shadcn.com/docs/components/button)

Displays a button or a component that looks like a button.

## Installation

```bash
pnpm dlx shadcn@latest add button
```

## Basic usage

```tsx
import { Button } from "@/components/ui/button"

export function Example() {
  return <Button variant="outline">Button</Button>
}
```

## Variants

| Prop | Type | Default |
|------|------|---------|
| `variant` | `"default" \| "outline" \| "ghost" \| "destructive" \| "secondary" \| "link"` | `"default"` |
| `size` | `"default" \| "xs" \| "sm" \| "lg" \| "icon" \| "icon-xs" \| "icon-sm" \| "icon-lg"` | `"default"` |

### Variant examples

```tsx
<Button>Default</Button>
<Button variant="outline">Outline</Button>
<Button variant="secondary">Secondary</Button>
<Button variant="ghost">Ghost</Button>
<Button variant="destructive">Destructive</Button>
<Button variant="link">Link</Button>
```

## Common patterns

### With icon

Add `data-icon="inline-start"` or `data-icon="inline-end"` on the icon for correct spacing.

```tsx
import { ArrowUpIcon } from "lucide-react"
import { Button } from "@/components/ui/button"

<Button>
  <ArrowUpIcon data-icon="inline-start" />
  Upload
</Button>
```

### Loading / spinner

```tsx
import { Button } from "@/components/ui/button"
import { Spinner } from "@/components/ui/spinner"

<Button disabled>
  <Spinner data-icon="inline-start" />
  Loading
</Button>
```

### As link

Use `buttonVariants` for links—do **not** use `<Button asChild>` with `<a>` (Base UI applies `role="button"` and overrides link semantics).

```tsx
import { buttonVariants } from "@/components/ui/button"

<a href="/login" className={buttonVariants({ variant: "outline" })}>
  Login
</a>
```

## Tailwind v4 cursor note

Tailwind v4 uses `cursor: default` on buttons. To keep pointer cursor:

```css
@layer base {
  button:not(:disabled),
  [role="button"]:not(:disabled) {
    cursor: pointer;
  }
}
```

Or init with: `npx shadcn@latest init --pointer`

## Notes

- `rounded-full` class makes pill-shaped buttons.
- Use `ButtonGroup` for grouped button layouts.
- See [Button Group](https://ui.shadcn.com/docs/components/button-group) for grouped actions.

## Related

- [Button Group](https://ui.shadcn.com/docs/components/button-group)
- [Spinner](https://ui.shadcn.com/docs/components/spinner)
