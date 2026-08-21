# Cult UI — Motion-Rich shadcn Components

Saved notes for [Cult UI](https://www.cult-ui.com/docs/components/) — niche animated components for shadcn/ui projects (Tailwind v4 + Motion).

## Saved components

| Component | Notes | Official doc |
|-----------|-------|--------------|
| _None yet_ | Copy `templates/component-note.md` | — |

## Components

- [ ] 3D Carousel — https://www.cult-ui.com/docs/components/3d-carousel
- [ ] Bg Animated Button — https://www.cult-ui.com/docs/components/bg-animate-button
- [ ] Color Picker — https://www.cult-ui.com/docs/components/color-picker
- [ ] Dock — https://www.cult-ui.com/docs/components/dock
- [ ] Dynamic Island — https://www.cult-ui.com/docs/components/dynamic-island
- [ ] Expandable — https://www.cult-ui.com/docs/components/expandable
- [ ] Family Button — https://www.cult-ui.com/docs/components/family-button
- [ ] Feature Carousel — https://www.cult-ui.com/docs/components/feature-carousel
- [ ] Floating Panel — https://www.cult-ui.com/docs/components/floating-panel
- [ ] Glass Effect — https://www.cult-ui.com/docs/components/glass-effect
- [ ] Gradient Heading — https://www.cult-ui.com/docs/components/gradient-heading
- [ ] Light Board — https://www.cult-ui.com/docs/components/light-board
- [ ] Loading Carousel — https://www.cult-ui.com/docs/components/loading-carousel
- [ ] Logo Carousel — https://www.cult-ui.com/docs/components/logo-carousel
- [ ] Neumorph Button — https://www.cult-ui.com/docs/components/neumorph-button
- [ ] Neumorph Eyebrow — https://www.cult-ui.com/docs/components/neumorph-eyebrow
- [ ] Popover Form — https://www.cult-ui.com/docs/components/popover-form
- [ ] Shift Card — https://www.cult-ui.com/docs/components/shift-card
- [ ] Side Panel — https://www.cult-ui.com/docs/components/side-panel
- [ ] Sortable List — https://www.cult-ui.com/docs/components/sortable-list
- [ ] Texture Button — https://www.cult-ui.com/docs/components/texture-button
- [ ] Texture Card — https://www.cult-ui.com/docs/components/texture-card
- [ ] Texture Overlay — https://www.cult-ui.com/docs/components/texture-overlay
- [ ] Tweet Grid — https://www.cult-ui.com/docs/components/tweet-grid

Browse all: https://www.cult-ui.com/docs/components/

## Install pattern

Add Cult UI registry to `components.json`:

```json
{
  "registries": {
    "@cult-ui": "https://cult-ui.com/r/{name}.json"
  }
}
```

```bash
npx shadcn@latest add @cult-ui/neumorph-button
# or direct URL
pnpm dlx shadcn@latest add https://cult-ui.com/r/popover-form.json
```

MCP setup: https://www.cult-ui.com/docs/mcp-server
