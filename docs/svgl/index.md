# SVGL — SVG Logo Library

Saved notes for [SVGL](https://svgl.app/) — a searchable library of **665+ brand SVG logos**.

Not a React component library — use for icons, brand marks, and design references.

## Saved entries

| Logo / category | Notes | Link |
|-----------------|-------|------|
| _None yet_ | Save usage snippets in `components/` | — |

## What it is

- Free SVG logos (Stripe, Vercel, GitHub, Google, etc.)
- Sortable A–Z catalog
- Copy SVG directly from the site
- Open source: [github.com/pheralb/svgl](https://github.com/pheralb/svgl)

## Common use cases

- Navbar / footer brand strips
- Integration pages (“Works with…”)
- Tech stack badges on portfolio sites
- Figma → code logo references

## Usage pattern (React)

```tsx
// Option 1: inline SVG copied from svgl.app
export function StripeLogo(props: React.SVGProps<SVGSVGElement>) {
  return (
    <svg viewBox="..." {...props}>
      {/* paste path from SVGL */}
    </svg>
  )
}

// Option 2: save as public/stripe.svg and use next/image or <img>
```

## Browse by need

| Need | Start here |
|------|------------|
| All logos | https://svgl.app/ |
| Search a brand | Use site search (⌘K) |
| Add to project | Copy SVG from logo page |

## Sample brands (check site for full list)

- Stripe — https://svgl.app/
- Vercel, GitHub, Google, Microsoft, Adobe
- Dev tools: Cursor, OpenAI, Midjourney, Render, Xata
- Productivity: ClickUp, Trello, Notion-style apps

> Tip: Logos update often — always copy from the live site rather than caching old SVG paths.
