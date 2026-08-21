# Frontend UI Resources — Index

Central index for saved UI and frontend development notes.

## Searchable catalog (pricing, tiers, categories)

Filterable metadata for all **25 resources**:

| File | Purpose |
|------|---------|
| [`catalog/resources.json`](../catalog/resources.json) | Machine-readable — pricing, tiers, categories, stack, flags |
| [`catalog/FILTERS.md`](../catalog/FILTERS.md) | Filter guide + jq examples |
| [`catalog/filter.sh`](../catalog/filter.sh) | CLI: `./catalog/filter.sh --pricing free --category motion-effects` |

### Pricing at a glance

| Model | Count | Examples |
|-------|-------|----------|
| **free** (100% OSS) | 11 | shadcn/ui, Smooth UI, Animata, PatternCraft |
| **freemium** (free + paid) | 11 | Magic UI, ReUI, 21st.dev, Aceternity, Kokonut UI |
| **inspiration** | 2 | 60fps, CTA.gallery |
| **saas** | 1 | Banani |

See [`catalog/FILTERS.md`](../catalog/FILTERS.md) for paid tier prices (one-time vs subscription).

---

## Component libraries (React / web)

| Library | Style | Index | Official docs |
|---------|-------|-------|---------------|
| shadcn/ui | Accessible, Radix-based, copy-paste | [index](./shadcn/index.md) | [ui.shadcn.com](https://ui.shadcn.com/docs/components) |
| shadcn.io | Blocks, AI chat, examples (unofficial) | [index](./shadcn-io/index.md) | [shadcn.io](https://www.shadcn.io/) |
| 21st.dev | Community registry (12k+ items) | [index](./21st-dev/index.md) | [21st.dev](https://21st.dev/) |
| ReUI | Dashboard primitives + 1k examples | [index](./reui/index.md) | [reui.io](https://reui.io/docs) |
| Untitled UI | Tailwind v4 + React Aria | [index](./untitledui/index.md) | [untitledui.com](https://www.untitledui.com/react/components) |
| Tailark | Marketing blocks & pages | [index](./tailark/index.md) | [tailark.com](https://tailark.com/) |
| UI-Layouts | Components, 3D effects, blocks | [index](./ui-layouts/index.md) | [ui-layouts.com](https://ui-layouts.com/) |
| Aceternity UI | Motion-powered, marketing-heavy | [index](./aceternity/index.md) | [ui.aceternity.com](https://ui.aceternity.com/components/) |
| Magic UI | Animated landing-page components | [index](./magicui/index.md) | [magicui.design](https://magicui.design/docs/components) |
| Animate UI | Animated shadcn distribution | [index](./animate-ui/index.md) | [animate-ui.com](https://animate-ui.com/docs/components) |
| Animata | 155+ animated effects | [index](./animata/index.md) | [animata.design](https://animata.design/components) |
| Motion Primitives | Motion building blocks (~34) | [index](./motion-primitives/index.md) | [motion-primitives.com](https://motion-primitives.com/docs) |
| Cult UI | Motion-rich shadcn extensions | [index](./cult-ui/index.md) | [cult-ui.com](https://www.cult-ui.com/docs/components/) |
| Smooth UI | shadcn + motion (130+) | [index](./smoothui/index.md) | [smoothui.dev](https://smoothui.dev/) |
| Kokonut UI | Animated shadcn (100+) | [index](./kokonutui/index.md) | [kokonutui.com](https://kokonutui.com/) |
| CuiCui | Animated app + marketing UI | [index](./cuicui/index.md) | [cuicui.day](https://cuicui.day/application-ui) |
| Luxe UI | Elegant Radix + Motion | [index](./luxeui/index.md) | [luxeui.com](https://www.luxeui.com/) |

## Mobile

| Library | Index | Official docs |
|---------|-------|---------------|
| React Native Reusables | [index](./react-native-reusables/index.md) | [reactnativereusables.com](https://reactnativereusables.com/) |

## Assets, patterns & inspiration

| Resource | Type | Index | Link |
|----------|------|-------|------|
| SVGL | SVG brand logos | [index](./svgl/index.md) | [svgl.app](https://svgl.app/) |
| Uiverse | HTML/CSS/React snippets | [index](./uiverse/index.md) | [uiverse.io](https://uiverse.io/) |
| PatternCraft | CSS/Tailwind backgrounds | [index](./patterncraft/index.md) | [patterncraft.fun](https://patterncraft.fun/) |
| 60fps | Animation inspiration shots | [index](./60fps/index.md) | [60fps.design](https://60fps.design/) |
| CTA.gallery | CTA design inspiration | [index](./cta-gallery/index.md) | [cta.gallery](https://cta.gallery/) |

## Design tools (not copy-paste code)

| Tool | Index | Link |
|------|-------|------|
| Banani | AI UI design + export | [index](./banani/index.md) | [banani.co](https://www.banani.co/) |

## YouTube / community list (mapped)

| Name in lists | This repo |
|---------------|-----------|
| Reui | [reui](./reui/index.md) |
| Tailark | [tailark](./tailark/index.md) |
| Motion primitives | [motion-primitives](./motion-primitives/index.md) |
| Coconut ui | [kokonutui](./kokonutui/index.md) |
| Smooth ui | [smoothui](./smoothui/index.md) |
| Cult ui | [cult-ui](./cult-ui/index.md) |
| Patterncraft | [patterncraft](./patterncraft/index.md) |

## Workflow

1. Pick a library index above.
2. Copy `templates/component-note.md` → `docs/<library>/components/<name>.md`.
3. Fill in install command, usage, props, and personal notes.
4. Check it off in the library index.

## Planned sections

- `docs/tailwind/` — utility patterns
- `docs/react/` — hooks and architecture
- `docs/accessibility/` — a11y checklists
