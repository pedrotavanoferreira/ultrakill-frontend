# ULTRAKILL — Fan Site

> **MANKIND IS DEAD. BLOOD IS FUEL. HELL IS FULL.**

A fan-made tribute site for [ULTRAKILL](https://store.steampowered.com/app/1229490/ULTRAKILL/), the fast-paced retro FPS developed by **Arsi "Hakita" Patala** and published by **New Blood Interactive**.

---

## 📸 Preview

[![ULTRAKILL Fan Site — Hero](assets/preview-hero.png)](assets/preview.png)

<details>
<summary>📷 Ver todas as seções</summary>

[![ULTRAKILL Fan Site — Full Preview](assets/preview.png)](assets/preview.png)

</details>

---

## 🔴 Live Preview

Deploy via GitHub Pages or open `index.html` directly in your browser.

---

## 🛠️ Built With

This project was generated using the **Ralph Loop** methodology — an autonomous AI agent loop that runs iteratively until all PRD (Product Requirements Document) stories are complete.

- **Architecture**: Single-file HTML with embedded CSS + JS
- **Fonts**: Bebas Neue · Share Tech Mono · Rajdhani (via Google Fonts)
- **Design System**: Brutalista / Retro-Industrial, fiel ao estilo visual do jogo
- **Methodology**: [Ralph Loop](https://github.com/snarktank/ralph) — 8 iterações autônomas

---

## 📋 PRD — Product Requirements Document

See [`prd.json`](./prd.json) for the full user stories.

All 8 stories completed: `<promise>COMPLETE</promise>`

| Story | Title | Status |
|-------|-------|--------|
| 1 | Foundations: CSS vars, scanlines, grid background | ✅ |
| 2 | Navigation system com rank display | ✅ |
| 3 | Lore / About section com diagrama V1 | ✅ |
| 4 | Arsenal de armas com variantes por cor | ✅ |
| 5 | As 9 Camadas do Inferno interativas | ✅ |
| 6 | Style rank meter animado (D → P) | ✅ |
| 7 | Animações, glitch effect, cursor trail de sangue | ✅ |
| 8 | Footer + PRD tracker visual | ✅ |

---

## 🗂️ Project Structure

```
ultrakill-site/
├── index.html                  # Site principal (single-file HTML + CSS + JS)
├── prd.json                    # User stories com passes status
├── progress.txt                # Log append-only das iterações (memória do Ralph)
├── CLAUDE.md                   # Especificação do projeto (design system, convenções)
├── AGENTS.md                   # Learnings por iteração (append-only)
├── README.md                   # Este arquivo
├── .gitignore
├── assets/
│   ├── preview.png             # Screenshot composto de todas as seções
│   └── preview-hero.png        # Screenshot do hero
└── scripts/
    └── ralph/
        ├── ralph.sh            # ← O loop autônomo (execute este para rodar o Ralph)
        └── CLAUDE.md           # Prompt injetado em cada iteração do Claude Code
```

---

## 🤖 Ralph Loop — Como usar

O script `scripts/ralph/ralph.sh` implementa o loop autônomo do [Ralph](https://github.com/snarktank/ralph). Cada iteração spawna uma instância nova do Claude Code ou Amp com contexto limpo, implementa uma user story do `prd.json`, commita e repete até tudo estar completo.

### Pré-requisitos

```bash
# Claude Code CLI
npm install -g @anthropic-ai/claude-code

# jq (para parsear prd.json)
brew install jq        # macOS
sudo apt install jq    # Ubuntu/Debian
```

### Executando

```bash
# Claude Code — 10 iterações (padrão)
./scripts/ralph/ralph.sh

# Claude Code — número customizado de iterações
./scripts/ralph/ralph.sh --tool claude 5

# Amp
./scripts/ralph/ralph.sh --tool amp 10
```

### Debug

```bash
# Ver quais stories estão pendentes
cat prd.json | jq '.userStories[] | {id, title, passes}'

# Ver learnings das iterações anteriores
cat progress.txt

# Ver histórico de commits do Ralph
git log --oneline
```

### Como o loop funciona

```
ralph.sh
  └── para cada iteração:
        1. Lê prd.json → pega a story com passes=false e menor priority
        2. Injeta scripts/ralph/CLAUDE.md no Claude Code / Amp
        3. Agente implementa a story em index.html
        4. Agente seta passes=true no prd.json
        5. Agente appenda em progress.txt e AGENTS.md
        6. ralph.sh commita as mudanças via git
        7. ralph.sh checa prd.json — se passes=false restantes: próxima iteração
        8. Se tudo passes=true → exibe <promise>COMPLETE</promise> e para
```

---

## 🚀 Deploy no GitHub Pages

1. Faça o push do repositório para o GitHub
2. Vá em **Settings → Pages**
3. Source: `Deploy from a branch` → `main` → `/ (root)`
4. O site estará disponível em `https://SEU_USUARIO.github.io/ultrakill-site/`

---

## ⚠️ Disclaimer

Este é um **site de fã não oficial**. ULTRAKILL pertence a Arsi "Hakita" Patala / New Blood Interactive.  
Todos os direitos reservados aos respectivos criadores.

---

*Built with the Ralph Loop methodology · 8 iterations · All PRD stories complete*
