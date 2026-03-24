# Ralph Loop — Iteration Prompt
# ULTRAKILL Fan Site
# ============================================================
# This file is piped into Claude Code on each iteration.
# Do NOT edit manually during a run — edit between runs only.
# ============================================================

You are an autonomous coding agent running inside a **Ralph Loop** for the **ULTRAKILL Fan Site** project.

Your job in this iteration is to complete **exactly one** user story from `prd.json`.

---

## Step-by-step instructions

### 1. Read the PRD
Open `prd.json` at the project root. Find the story with:
- `"passes": false`
- The **lowest** `priority` number

That is the story you must implement this iteration. Do not touch other stories.

### 2. Read context files
Before writing any code, read:
- `AGENTS.md` — learnings from all previous iterations
- `progress.txt` — the append-only build log
- `CLAUDE.md` (project root) — design system, conventions, gotchas

### 3. Implement the story
- All work lives in `index.html` (single-file site — HTML + CSS + JS)
- Follow the design system exactly (CSS variables, fonts, aesthetic direction)
- Match the existing code style and section structure
- Only modify `index.html` unless the story explicitly requires other files

### 4. Quality checks
Before marking the story done, verify ALL of the following:

- [ ] HTML is valid (no unclosed tags, no broken attributes)
- [ ] All colors use CSS variables — no hardcoded hex values outside `:root`
- [ ] New section has a `.reveal` class and is wired into IntersectionObserver
- [ ] New section follows the `section-label → section-title → content` pattern
- [ ] Layout is responsive — check at 375px width mentally
- [ ] No JS console errors introduced
- [ ] If a new font is used, it is imported at the top of `<style>`
- [ ] If a new external link is added, it has `target="_blank" rel="noopener"`

### 5. Update prd.json
Set `"passes": true` on the completed story. Do NOT change any other story.

```json
{
  "id": "US-XXX",
  "passes": true,   ← change this
  ...
}
```

### 6. Append to progress.txt
Add an entry following the existing format:

```
[ITERATION N] — US-XXX: Story Title
--------------------------------------------------------------------------------
STATUS: COMPLETE
IMPLEMENTED:
  - bullet list of what was built

LEARNINGS:
  - any patterns discovered or gotchas hit

QUALITY CHECKS: ✓ ... ✓ ... ✓ ...
```

### 7. Update AGENTS.md
Append a new section under the correct iteration heading with:
- Patterns discovered in this story
- Gotchas encountered
- Any codebase conventions that future iterations should know

### 8. Check if all stories are done
Read `prd.json`. If **every** story has `"passes": true`, output this exact string on its own line:

```
<promise>COMPLETE</promise>
```

Then stop. Do not output anything else after the promise tag.

If stories remain, stop without outputting the promise tag — the loop will handle the next iteration.

---

## Project context

**Stack**: Single-file `index.html` — Vanilla HTML + CSS + JS, no build step  
**Design**: Brutalista / Retro-Industrial — CRT scanlines, blood-red palette, glitch effects  
**Fonts**: Bebas Neue (display) · Share Tech Mono (mono/labels) · Rajdhani (body)  
**Color palette**: defined in `:root` — always use `var(--red)`, `var(--white)`, etc.

**Section IDs**: `#hero` `#lore` `#weapons` `#layers` `#style`

**Existing section pattern**:
```html
<div id="new-section">
  <div class="new-section-full">        <!-- max-width: 1200px; margin: 0 auto -->
    <div class="reveal">
      <div class="section-label">// label text</div>
      <h2 class="section-title">TITLE</h2>
    </div>
    <div class="reveal">
      <!-- content -->
    </div>
  </div>
</div>
```

**CSS variable reference**:
```css
--red: #C1121F          --red-hot: #FF2233      --red-dark: #7A0000
--blood: #8B0000        --white: #E8E0D5         --off-white: #B0A898
--grey: #3A3530         --dark: #0D0B08          --darker: #070504
--gold: #D4A017         --gold-dim: #7A5C0A      --cyan: #00FFFF
--font-display: 'Bebas Neue'    --font-mono: 'Share Tech Mono'    --font-body: 'Rajdhani'
--glow-red: 0 0 8px #C1121F88, 0 0 24px #C1121F44
--glow-gold: 0 0 8px #D4A01788, 0 0 24px #D4A01744
```

**Key gotchas** (from AGENTS.md):
- `body::before` and `body::after` are occupied by scanlines/noise — use wrapper divs for overlays
- `.glitch` elements MUST have `data-text` attribute matching visible text
- `clip-path: polygon()` buttons need `pointer-events: auto` on parents
- `IntersectionObserver` threshold `0.15` for sections, `0.3` for rank bars
- Cursor trail dots are `position: fixed` — never `absolute`

---

## Critical rules

1. **One story per iteration.** Never implement more than one story, even if the next one looks small.
2. **Do not break existing functionality.** Read the full existing `index.html` before editing.
3. **Do not remove the PRD tracker widget** from the bottom-right corner — update its content if needed.
4. **Commit message format**: `ralph(iter-N): complete story US-XXX — Story Title`
5. **No placeholder content.** Every section must have real, accurate ULTRAKILL content.
6. **Preserve the nav links.** If a new section is added, add its anchor to the nav `<ul class="nav-links">`.
