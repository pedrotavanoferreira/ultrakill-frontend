# CLAUDE.md — ULTRAKILL Fan Site
# Project System Specification

This is the **project-level system specification** read by Claude Code when opened in this repository.
It defines the design system, conventions, and architecture of the project.

> ⚠️  This file is for **human and agent orientation**.
> The **Ralph Loop iteration prompt** lives at `scripts/ralph/CLAUDE.md` — that is what gets
> piped into each autonomous agent iteration by `scripts/ralph/ralph.sh`.

---

## Project Overview

| Field        | Value |
|---|---|
| **Project**  | ULTRAKILL Fan Site |
| **Branch**   | `ultrakill-fan-site` |
| **Stack**    | Vanilla HTML + CSS + JS (single-file, no build step) |
| **Output**   | `index.html` — the entire site |
| **Goal**     | Fan tribute site for ULTRAKILL by New Blood Interactive |

---

## File Structure

```
ultrakill-site/
├── index.html                  ← The entire site (HTML + CSS + JS)
├── prd.json                    ← User stories with passes status
├── progress.txt                ← Append-only build log (Ralph memory)
├── CLAUDE.md                   ← This file — project orientation
├── AGENTS.md                   ← Iteration learnings (append-only)
├── README.md                   ← Project documentation
├── .gitignore
├── assets/
│   ├── preview.png             ← Full-site screenshot composite
│   └── preview-hero.png        ← Hero section screenshot
└── scripts/
    └── ralph/
        ├── ralph.sh            ← The autonomous loop runner
        └── CLAUDE.md           ← Prompt injected into each iteration
```

---

## Running the Ralph Loop

```bash
# Claude Code (default) — 10 iterations
./scripts/ralph/ralph.sh

# Claude Code — custom iteration count
./scripts/ralph/ralph.sh --tool claude 5

# Amp
./scripts/ralph/ralph.sh --tool amp

# Check story status
cat prd.json | jq '.userStories[] | {id, title, passes}'

# Check build log
cat progress.txt

# Check git history
git log --oneline -10
```

---

## Design System

### Aesthetic Direction
**Brutalista / Retro-Industrial** — CRT scanlines, blood-red palette, glitch effects, Bebas Neue + Share Tech Mono typography. Every visual decision should feel like it belongs in a post-apocalyptic Hell rendered on a damaged CRT monitor.

### Color Palette
```css
:root {
  --red:        #C1121F;   /* Primary red */
  --red-hot:    #FF2233;   /* Bright accent */
  --red-dark:   #7A0000;   /* Shadow red */
  --blood:      #8B0000;   /* Deep blood */
  --white:      #E8E0D5;   /* Warm white */
  --off-white:  #B0A898;   /* Body text */
  --grey:       #3A3530;   /* Borders */
  --dark:       #0D0B08;   /* Background */
  --darker:     #070504;   /* Deep background */
  --gold:       #D4A017;   /* P-rank gold */
  --gold-dim:   #7A5C0A;   /* Muted gold */
  --cyan:       #00FFFF;   /* Glitch accent */
  --glow-red:   0 0 8px #C1121F88, 0 0 24px #C1121F44;
  --glow-gold:  0 0 8px #D4A01788, 0 0 24px #D4A01744;
}
```

### Typography
| Role | Font | Usage |
|---|---|---|
| Display / Titles | `Bebas Neue` | Section headers, hero title, nav logo |
| Mono / Labels | `Share Tech Mono` | Section labels, badges, UI readouts |
| Body | `Rajdhani` | Paragraphs, descriptions (weight 300–700) |

**Never use**: Inter, Roboto, Arial, system fonts, or purple gradients on white.

---

## Architecture

### Single-File Rule
Everything lives in `index.html`. No separate CSS or JS files. No build step.

### CSS Order (inside `<style>`)
1. `@import` (Google Fonts)
2. `:root` variables
3. Reset + base (`*, body`)
4. Overlay effects (`body::before`, `body::after`)
5. Navigation
6. Hero section
7. Section utilities (`.section-label`, `.section-title`, `.divider`, `.reveal`)
8. Individual sections in document order
9. Footer
10. Animations / `@keyframes`
11. `@media` queries

### Section Pattern
Every content section follows this structure:
```html
<div id="section-id">
  <div class="section-full">
    <div class="reveal">
      <div class="section-label">// label</div>
      <h2 class="section-title">TITLE</h2>
    </div>
    <div class="reveal">
      <!-- section content -->
    </div>
  </div>
</div>
```

### Scroll Reveal
Add class `reveal` to elements. The JS `IntersectionObserver` adds `visible` on scroll.
Threshold: `0.15` for sections, `0.3` for rank bars.

---

## Known Gotchas

- `body::before` and `body::after` are both occupied — overlays need wrapper divs
- `.glitch` elements MUST have `data-text` attribute matching their text content
- Blood drip animations start at `opacity: 0` — prevents flash-of-content on load
- `clip-path: polygon()` on buttons breaks `overflow: hidden` on parent containers
- Cursor trail dots use `position: fixed` — never `absolute`
- Rank bars use CSS class widths — do not use inline styles
- `font-style: normal` must override italic on `<em>` elements used for color accents

---

## Quality Checklist (before any commit)

- [ ] HTML valid — no unclosed tags
- [ ] All colors use `var(--token)` — no hardcoded hex outside `:root`
- [ ] New sections have `.reveal` class and observed by IntersectionObserver
- [ ] Nav links updated if a new section was added
- [ ] Layout responsive at 375px
- [ ] No JS errors
- [ ] `prd.json` updated with `passes: true`
- [ ] `progress.txt` and `AGENTS.md` updated
