# Resource catalog — filter guide

Machine-readable catalog: [`resources.json`](./resources.json)  
Schema: [`schema.json`](./schema.json)

Use this file to understand filter dimensions. Query examples use [`jq`](https://jqlang.org/) (preinstalled on many Macs via `brew install jq`).

---

## Quick summary by pricing model

| Model | Meaning | Count | Resources |
|-------|---------|-------|-----------|
| **free** | 100% free OSS, no paid tier | 11 | shadcn/ui, Animate UI, Animata, Motion Primitives, Smooth UI, CuiCui, Luxe UI, RN Reusables, SVGL, Uiverse, PatternCraft |
| **freemium** | Free tier + paid upgrade | 11 | shadcn.io, 21st.dev, ReUI, Untitled UI, Tailark, UI-Layouts, Aceternity, Magic UI, Cult UI, Kokonut UI |
| **inspiration** | Browse only, no installable code | 2 | 60fps, CTA.gallery |
| **saas** | Subscription design tool | 1 | Banani |

---

## Filter dimensions

### `pricingModel`

| Value | Use when |
|-------|----------|
| `free` | You want zero-cost, full library access |
| `freemium` | Free core + optional one-time or subscription upsell |
| `inspiration` | Motion/CTA reference only |
| `saas` | Monthly AI design tool |

### `categories` (multi-tag)

| Category | Examples |
|----------|----------|
| `component-library` | shadcn/ui, Untitled UI, Luxe UI |
| `block-library` | Tailark, ReUI Pro blocks, Magic UI Pro |
| `registry-aggregator` | 21st.dev, shadcn.io |
| `motion-effects` | Magic UI, Animata, Aceternity, Smooth UI |
| `marketing-ui` | Tailark, Aceternity blocks, CTA.gallery |
| `dashboard-ui` | ReUI, Untitled PRO dashboards |
| `ai-ui` | shadcn.io AI, Cult Pro, Banani |
| `mobile-ui` | React Native Reusables |
| `assets` | SVGL, Uiverse |
| `backgrounds` | PatternCraft |
| `inspiration` | 60fps, CTA.gallery |
| `design-tool` | Banani |
| `icons` | SVGL, ReUI Ultimate icons |

### `contentTypes`

`components` · `blocks` · `templates` · `patterns` · `icons` · `examples` · `shots` · `prompts` · `backgrounds` · `logos`

### `platforms`

`web` · `mobile` · `native` · `figma`

### Boolean flags

| Flag | Meaning |
|------|---------|
| `openSource` | Has OSS / copy-paste source on free tier |
| `commercialUseFreeTier` | Free tier allows commercial projects |
| `mcpSupport` | MCP server for AI-assisted install |
| `aiFeatures` | Built-in AI generation or AI-specific UI |
| `shadcnCompatible` | Works with shadcn CLI / registry pattern |

---

## Paid tier cheat sheet (one-time vs subscription)

### One-time payment (lifetime)

| Resource | Tier | Price (USD) | Gets you |
|----------|------|-------------|----------|
| ReUI | Pro | $249 | 518+ blocks |
| ReUI | Ultimate | $499 | + icons & templates |
| Tailark | Essentials | $249 | Premium blocks + illustrations |
| Tailark | Complete | $299 | + full pages |
| Tailark | Team | $499 | + 10 seats |
| UI-Layouts | Pro Creator | $139 | 150+ premium blocks |
| UI-Layouts | Forever Builder | $198 | + all templates, lifetime updates |
| Aceternity | Lifetime | $299 | All-access blocks + templates |
| Magic UI | Pro | $199 | 50+ sections, 9+ templates |
| Cult UI | Pro | ~$129–179 | Blocks, templates, full-stack |
| Kokonut UI | Pro | ~$119–139 | Premium components + templates |
| Untitled UI | React PRO | from $349 | 5k+ components, page examples |

### Subscription (recurring)

| Resource | Tier | Price (USD/mo) | Gets you |
|----------|------|----------------|----------|
| shadcn.io | Pro | ~$19 | 6k blocks + MCP |
| 21st.dev | Builder | $6–8 | Unlimited copies |
| 21st.dev | Builder + AI | from $15 | + AI credits |
| Banani | Plus | $12 (annual) | Figma/code export |
| Banani | Pro | $30 (annual) | Unlimited credits |
| Aceternity | Annual | $249/yr | 1 year all-access |

---

## jq query examples

Run from repo root:

```bash
# All 100% free libraries
jq '.resources[] | select(.pricingModel == "free") | .name' catalog/resources.json

# Freemium + shadcn-compatible + MCP
jq '.resources[] | select(.pricingModel == "freemium" and .shadcnCompatible == true and .mcpSupport == true) | {name, url}' catalog/resources.json

# Motion / animation libraries only
jq '.resources[] | select(.categories | index("motion-effects")) | .name' catalog/resources.json

# Marketing blocks under $300 one-time
jq '.resources[] | select(.categories | index("marketing-ui")) | {name, tiers: [.tiers[] | select(.cost.period == "one-time" and .cost.amount <= 300)]}' catalog/resources.json

# Mobile-capable resources
jq '.resources[] | select(.platforms | index("mobile")) | .name' catalog/resources.json

# Inspiration-only (no code to install)
jq '.resources[] | select(.pricingModel == "inspiration") | .name' catalog/resources.json

# AI-related (flag or category)
jq '.resources[] | select(.aiFeatures == true or (.categories | index("ai-ui"))) | {name, pricingModel}' catalog/resources.json

# Free tier allows commercial use
jq '.resources[] | select(.commercialUseFreeTier == true) | .name' catalog/resources.json

# Search by alias (e.g. "coconut ui")
jq '.resources[] | select(.aliases[] | test("coconut"; "i")) | .name' catalog/resources.json
```

---

## Suggested filter combos for common needs

| I need… | Filter |
|---------|--------|
| Zero budget, production React UI | `pricingModel=free` + `categories` contains `component-library` |
| Landing page blocks, free first | `categories` contains `block-library` + check free tier in `tiers[0]` |
| ChatGPT-style UI | `categories` contains `ai-ui` + `contentTypes` contains `components` |
| React Native | `platforms` contains `mobile` |
| Brand logos | `contentTypes` contains `logos` |
| CSS backgrounds only | `categories` contains `backgrounds` |
| Motion reference before coding | `pricingModel=inspiration` |
| Cursor MCP install | `mcpSupport=true` |

---

## Updating the catalog

When adding a new resource:

1. Add entry to `catalog/resources.json` following `schema.json`
2. Set `lastVerified` to today
3. Add `docs/<slug>/index.md` in the repo
4. Link from `docs/index.md`

Pricing changes frequently — re-check official `pricingUrl` quarterly.
