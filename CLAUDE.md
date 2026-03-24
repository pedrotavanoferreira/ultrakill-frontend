# CLAUDE.md — ULTRAKILL Fan Site

This file is the **system specification** for the Ralph Loop agent running on this project.
It is automatically read by Claude Code at the start of each iteration.

---

## Project Overview

**Project**: ULTRAKILL Fan Site  
**Branch**: `main`  
**Stack**: Vanilla HTML + CSS + JS (single-file, no build step)  
**Goal**: Fan tribute site for the game ULTRAKILL by New Blood Interactive

---

## Ralph Loop Instructions

You are an autonomous coding agent running inside a Ralph Loop. Each iteration you must:

1. **Read** `prd.json` to find the highest-priority story where `passes: false`
2. **Implement** that single story completely
3. **Verify** by checking the HTML is valid and the section renders correctly
4. **Update** `prd.json` → set `passes: true` for the completed story
5. **Append** learnings to `progress.txt`
6. **Update** this `AGENTS.md` with any new patterns or gotchas discovered
7. If all stories have `passes: true`, output `<promise>COMPLETE</promise>` and stop

---

## Quality Checks

Before marking a story as `passes: true`, verify:

- [ ] HTML is valid (no unclosed tags)
- [ ] CSS variables are used consistently (`var(--red)`, `var(--white)`, etc.)
- [ ] Section is visible in browser without JS errors
- [ ] Responsive layout works at 375px width
- [ ] Animations use `will-change: transform` where needed
- [ ] No hardcoded colors outside of CSS variable definitions

---

## Design System

### Color Palette
```css
--red:        #C1121F   /* Primary red */
--red-hot:    #FF2233   /* Bright accent red */
--red-dark:   #7A0000   /* Shadow red */
--blood:      #8B0000   /* Deep blood red */
--white:      #E8E0D5   /* Warm white */
--off-white:  #B0A898   /* Body text */
--grey:       #3A3530   /* Borders */
--dark:       #0D0B08   /* Background */
--darker:     #070504   /* Deep background */
--gold:       #D4A017   /* P-rank gold */
--cyan:       #00FFFF   /* Glitch accent */
```

### Typography
- **Display / Titles**: `Bebas Neue` — All caps, generous letter-spacing
- **Mono / Labels**: `Share Tech Mono` — UI readouts, section labels, code-like text
- **Body**: `Rajdhani` — Weight 300–700, readable paragraph text

### Aesthetic Direction
Brutalista / Retro-Industrial. Think:
- CRT scanlines overlaid on everything
- Red grid backgrounds that drift upward
- Glitch effects on titles (CSS clip-path animation)
- Blood cursor trail (JS canvas-free dot trail)
- Clip-path polygon buttons (chamfered corners)

---

## Codebase Conventions

- **Single file**: Everything in `index.html`. No separate CSS/JS files.
- **CSS order**: Variables → Reset → Nav → Hero → Sections → Animations → Responsive
- **Section IDs**: `#hero`, `#lore`, `#weapons`, `#layers`, `#style`
- **Reveal animation**: Add class `reveal` to elements; JS IntersectionObserver adds `visible`
- **Section wrapper pattern**:
  ```html
  <div id="section-name">
    <div class="section-full">
      <div class="reveal">
        <div class="section-label">// label</div>
        <h2 class="section-title">TITLE</h2>
      </div>
      <!-- content with reveal class -->
    </div>
  </div>
  ```

---

## Known Gotchas

- `clip-path: polygon()` on buttons breaks `overflow: hidden` on parent — keep buttons outside overflow-hidden containers
- Blood drip animations use `opacity: 0` start — they won't flicker on load
- `.glitch::before` and `::after` use `content: attr(data-text)` — always set `data-text` attribute on `.glitch` elements
- Google Fonts import must be first `@import` inside `<style>` — otherwise it gets ignored
- `IntersectionObserver` for rank bars needs `threshold: 0.3` not `0.5` — bars are tall and 0.5 fires too late on mobile

---

## File Structure

```
index.html      ← The entire site
README.md       ← Project documentation  
CLAUDE.md       ← This file (Ralph system spec)
AGENTS.md       ← Iteration learnings (append-only)
prd.json        ← User stories with passes status
progress.txt    ← Append-only build log
.gitignore      ← Standard ignores
```
