# Frontend UI Resources

Personal reference library for frontend and UI development — markdown notes, snippets, and patterns from React component libraries, registries, asset sites, and design inspiration.

Master index: [docs/index.md](./docs/index.md)

**Filter by price, category, or stack:** [catalog/FILTERS.md](./catalog/FILTERS.md) · [catalog/resources.json](./catalog/resources.json)

```bash
./catalog/filter.sh --pricing free          # 100% free libraries
./catalog/filter.sh --category motion-effects --mcp
```

## Component libraries

| Library | Docs index |
|---------|------------|
| [shadcn/ui](https://ui.shadcn.com/docs/components) | [docs/shadcn/](./docs/shadcn/index.md) |
| [shadcn.io](https://www.shadcn.io/) | [docs/shadcn-io/](./docs/shadcn-io/index.md) |
| [21st.dev](https://21st.dev/) | [docs/21st-dev/](./docs/21st-dev/index.md) |
| [ReUI](https://reui.io/) | [docs/reui/](./docs/reui/index.md) |
| [Tailark](https://tailark.com/) | [docs/tailark/](./docs/tailark/index.md) |
| [UI-Layouts](https://ui-layouts.com/) | [docs/ui-layouts/](./docs/ui-layouts/index.md) |
| [Untitled UI](https://www.untitledui.com/react/components) | [docs/untitledui/](./docs/untitledui/index.md) |
| [Magic UI](https://magicui.design/docs/components) | [docs/magicui/](./docs/magicui/index.md) |
| [Aceternity UI](https://ui.aceternity.com/components/) | [docs/aceternity/](./docs/aceternity/index.md) |
| [Animate UI](https://animate-ui.com/docs/components) | [docs/animate-ui/](./docs/animate-ui/index.md) |
| [Animata](https://animata.design/components) | [docs/animata/](./docs/animata/index.md) |
| [Motion Primitives](https://motion-primitives.com/docs) | [docs/motion-primitives/](./docs/motion-primitives/index.md) |
| [Cult UI](https://www.cult-ui.com/docs/components/) | [docs/cult-ui/](./docs/cult-ui/index.md) |
| [Smooth UI](https://smoothui.dev/) | [docs/smoothui/](./docs/smoothui/index.md) |
| [Kokonut UI](https://kokonutui.com/) | [docs/kokonutui/](./docs/kokonutui/index.md) |
| [CuiCui](https://cuicui.day/application-ui) | [docs/cuicui/](./docs/cuicui/index.md) |
| [Luxe UI](https://www.luxeui.com/) | [docs/luxeui/](./docs/luxeui/index.md) |
| [React Native Reusables](https://reactnativereusables.com/) | [docs/react-native-reusables/](./docs/react-native-reusables/index.md) |

## Assets & inspiration

| Resource | Docs index |
|----------|------------|
| [SVGL](https://svgl.app/) — logos | [docs/svgl/](./docs/svgl/index.md) |
| [Uiverse](https://uiverse.io/) — CSS snippets | [docs/uiverse/](./docs/uiverse/index.md) |
| [PatternCraft](https://patterncraft.fun/) — backgrounds | [docs/patterncraft/](./docs/patterncraft/index.md) |
| [60fps](https://60fps.design/) — motion inspiration | [docs/60fps/](./docs/60fps/index.md) |
| [CTA.gallery](https://cta.gallery/) — CTA inspiration | [docs/cta-gallery/](./docs/cta-gallery/index.md) |
| [Banani](https://www.banani.co/) — AI design tool | [docs/banani/](./docs/banani/index.md) |

## How to use

1. Open a library index (e.g. `docs/magicui/index.md`).
2. Pick an unchecked item and open its official doc link.
3. Copy `templates/component-note.md` → `docs/<library>/components/<name>.md`.
4. Save install steps, usage, variants, and notes.
5. Check it off in the index.

## Install patterns (quick reference)

| Library | How you add components |
|---------|------------------------|
| shadcn/ui | `pnpm dlx shadcn@latest add button` |
| 21st.dev | Copy AI prompt or shadcn CLI from component page |
| ReUI | `npx shadcn@latest add @reui/...` + MCP |
| Tailark | `pnpm dlx shadcn@latest add @tailark-oss/...` |
| Magic UI | `pnpm dlx shadcn@latest add @magicui/magic-card` |
| Smooth UI | `npx shadcn@latest add @smoothui/animated-input` |
| Kokonut UI | `npx shadcn@latest add @kokonutui/particle-button` |
| Cult UI | `npx shadcn@latest add @cult-ui/neumorph-button` |
| Luxe UI | `npx luxe add button` |
| React Native Reusables | `npx @react-native-reusables/cli add button` |
| PatternCraft / 60fps / CTA.gallery | Inspiration — save notes, not install |
| SVGL / Uiverse | Copy SVG or CSS from site |

## License

Notes are for personal learning. Each source has its own license — see official repos and docs.
