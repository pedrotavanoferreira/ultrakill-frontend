# AGENTS.md — Iteration Learnings

This file is **append-only**. Each Ralph Loop iteration appends its discoveries here.
Future iterations (and human developers) read this before starting work.

---

## Iteration 1 — Foundations
**Story**: CSS variables, scanlines, noise overlay, grid background
**Date**: 2025

### Patterns Discovered
- Scanlines via `repeating-linear-gradient` on `body::before` with `mix-blend-mode: overlay` — no performance cost, pure CSS
- Noise texture via inline SVG data URI on `body::after` — avoids external asset dependency
- CSS custom properties defined on `:root` should cover ALL colors, NO hardcoded hex anywhere else in the file
- `cursor: crosshair` on `body` sets the sniper aesthetic immediately

### Gotchas
- `body::before` and `body::after` are both used — any future overlay effects need to use a wrapper `div`, not pseudo-elements on body
- `pointer-events: none` is REQUIRED on overlay pseudo-elements or clicks will be blocked

---

## Iteration 2 — Navigation
**Story**: Fixed nav with logo, links, rank display
**Date**: 2025

### Patterns Discovered
- Nav background: `linear-gradient(to bottom, rgba(7,5,4,0.98), rgba(7,5,4,0))` — creates a fade-out that blends with hero content
- Underline hover effect via `::after` pseudo with `width: 0 → 100%` transition is more reliable than `text-decoration`
- `nav-rank` flicker animation simulates CRT display instability — keyframes at 97–100% keep it subtle

### Gotchas
- Nav `z-index` must be ≥ 500 to clear hero grid and drip animations (which use `position: absolute`)
- Mobile: hide `.nav-links` at 768px, keep logo and rank for minimal nav

---

## Iteration 3 — Lore / About
**Story**: Split layout with lore text and V1 diagram
**Date**: 2025

### Patterns Discovered
- V1 diagram uses concentric `border-radius: 50%` rings with staggered `animation-delay` — simple but effective
- `radial-gradient` inset box-shadow on the V1 inner circle creates depth without images
- `grid-template-columns: 1fr 1fr` with `align-items: center` for the split layout
- Section label pattern: `flex + ::before line` is reusable across all sections

### Gotchas
- `font-style: normal` must be set on `em` elements to override italic — used for colored accent spans
- V1 diagram rings need `position: absolute` + `inset` values — `inset: -20px` goes OUTSIDE the parent, which is the desired outward-pulse look

---

## Iteration 4 — Weapons Arsenal
**Story**: Weapon cards grid with variants
**Date**: 2025

### Patterns Discovered
- `clip-path` on weapon cards for chamfered corners is NOT used here (only on buttons) — cards use `border` instead for easier hover states
- `::before` top-bar reveal on hover (`transform: scaleX(0 → 1)`) gives a "scanner" loading effect
- `::after` radial gradient glow on hover adds depth without repainting the whole card
- Variant dots use `currentColor` for border + box-shadow — change just `color` to theme a dot

### Gotchas
- `weapons-grid` uses `auto-fill` with `minmax(220px, 1fr)` — this correctly wraps on mobile without a media query
- Card `overflow: hidden` is needed to clip the top-bar `::before` pseudo-element during its scaleX animation

---

## Iteration 5 — Layers of Hell
**Story**: Numbered list of 9 layers with status badges
**Date**: 2025

### Patterns Discovered
- `counter-reset` + `counter-increment` on the list is declared but the actual numbers are hardcoded in the HTML — simpler for static content, avoids counter formatting complexity
- `border-left: 3px solid transparent` → `border-left-color: var(--red)` on hover is smoother than toggling border on/off (avoids layout shift)
- `padding-left: 28px → 40px` transition on hover gives a satisfying "indent" feel

### Gotchas  
- `grid-template-columns: 80px 1fr auto` — the `auto` column for badges shrinks to badge content width. On mobile, hide badges to prevent overflow.
- Layer numbers use `rgba(193,18,31,0.25)` at rest — they look "watermarked." The hover color change to full red is the payoff.

---

## Iteration 6 — Style Rank Meter
**Story**: Animated rank rows D through P
**Date**: 2025

### Patterns Discovered
- Rank bars use CSS class-based widths (`rank-D .rank-bar { width: 5%; }`) rather than inline styles — cleaner, more maintainable
- `P` rank bar uses `background: linear-gradient` + `animation: rainbowShift` with `filter: hue-rotate` — pure CSS rainbow effect, no JS
- `::after` sweep effect on hover (`left: -100% → 100%`) is a classic shimmer — uses `overflow: hidden` on parent

### Gotchas
- Rank bar `width: 0` default in base `.rank-bar` rule ensures bars start at 0 — but CSS transitions need to be triggered AFTER paint. IntersectionObserver sets `transition` property on scroll, which then applies the class-defined width.
- `rank-SS` and `rank-SSS` letter sizes need to be smaller (`2.4rem`, `2rem`) to fit the double/triple S in the 60px column

---

## Iteration 7 — Animations & Polish
**Story**: Scroll reveal, glitch effect, blood cursor trail, hero interactivity
**Date**: 2025

### Patterns Discovered
- Cursor trail: array of 12 pre-created divs, each lerping toward the previous one's position with factor `0.35`. No canvas needed.
- Glitch effect: `::before` (red clip) + `::after` (cyan clip) on `.glitch` elements using `clip-path: polygon()` — CSS only, 8s cycle with activity only at 94–99%
- `IntersectionObserver` with `unobserve()` after first trigger — reveals fire once, not repeatedly
- Hero title click adds a manual `skew` transform sequence via `setTimeout` chain for a satisfying tactile response

### Gotchas
- Cursor trail dots must be `position: fixed`, NOT `absolute` — `absolute` breaks when scrolling
- `requestAnimationFrame` loop for cursor trail MUST start before first mousemove or trail stutters on first interaction
- Glitch `::before`/`::after` need `z-index: -1` if they appear behind content, but here they layer over the text intentionally — no z-index needed

---

## Iteration 8 — Footer & PRD Tracker
**Story**: Footer, meta information, PRD status widget
**Date**: 2025

### Patterns Discovered
- PRD tracker widget: `position: fixed; bottom: 20px; right: 20px` — always visible during development, hover fades it out (`opacity: 0.3`) so it doesn't obstruct content review
- Footer uses `rgba(7,5,4,0.9)` background (slightly lighter than `--darker`) to visually separate from content
- `.footer-meta` line-height of `2` with `<br>` separators is more readable than multiple `<p>` tags for compact credits

### Gotchas
- The PRD tracker is a **visual demonstration** of the Ralph Loop philosophy embedded in the site itself — it should NOT be removed when deploying; it's part of the meta-narrative
- `<promise>COMPLETE</promise>` in the footer and tracker is intentional — it's the Ralph Loop stop signal surfaced as UI

---

## Summary — Full Build

**Total iterations**: 8  
**All stories**: `passes: true`  
**Output**: Single `index.html`, ~700 lines, zero dependencies (fonts via CDN only)  
**Performance**: No JS frameworks, no build step, opens instantly  

```
<promise>COMPLETE</promise>
```
