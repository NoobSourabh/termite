# Tailark — Marketing Blocks & Pages

Saved notes for [Tailark](https://tailark.com/) — shadcn registry of **marketing blocks**, full pages, and illustrations (Next.js + Tailwind).

## Saved blocks

| Block | Notes | Official doc |
|-------|-------|--------------|
| _None yet_ | Copy `templates/component-note.md` | — |

## Free OSS kits (@tailark-oss)

No account required — Mist, Dusk, Veil:

- [ ] Mist — clean, Notion-like light mode — https://tailark.com/
- [ ] Dusk — stylish, dark-mode-first — https://tailark.com/
- [ ] Veil — https://tailark.com/

Docs: https://tailark.com/docs

## Block types

- Hero sections
- Features
- Pricing
- Footers
- Stats
- Testimonials
- FAQs
- CTAs
- Full page kits (routes + layouts + MDX)

## Install pattern

Add registry to `components.json`:

```json
{
  "registries": {
    "@tailark-oss": "https://oss.tailark.com/r/{name}.json",
    "@tailark": "https://tailark.com/r/{name}.json"
  }
}
```

```bash
pnpm dlx shadcn@latest add @tailark-oss/hero-section-1
pnpm dlx shadcn@latest add @tailark/mist-hero-section-1
```

## Pro (Quartz)

Gated blocks, illustrations, pages — API key from Tailark dashboard.

## Stack

shadcn/ui · Tailwind CSS · Next.js · TypeScript · Radix + Base UI

GitHub: https://github.com/tailark/blocks
