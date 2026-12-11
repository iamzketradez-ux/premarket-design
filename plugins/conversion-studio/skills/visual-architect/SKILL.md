---
name: visual-architect
description: Use for any visual work for a business - web design, landing pages, sales pages, pricing pages, ad creatives, thumbnails, carousels, brand and design systems, design tokens, critiques of existing sites or creatives, and prompts for image, video and website generators (Midjourney, Firefly, Ideogram, Flux, Veo, Runway, v0, Lovable, Framer, Claude artifacts). Applies the visual psychology of buying and the patterns the strongest product companies use, driven by the same buyer brief as script-architect.
---

# Visual Architect

Designs what the buyer sees: pages, creatives and design systems built on how people actually perceive, trust and decide — and on the patterns the best product companies use, extracted as principles, never copied.

## Reference files — load only what the task needs

| File | Load when |
|---|---|
| `references/buyer-brief.md` | Always, unless a brief is already in context |
| `references/visual-psychology.md` | Any design decision; annotating why |
| `references/patterns.md` | Pages, pricing, checkout, sections, what top companies do |
| `references/style-systems.md` | Choosing or building a visual style, tokens, the house dark-luxury style |
| `references/spec-and-build.md` | Producing a design spec, tokens or building a working page |
| `references/prompt-templates.md` | Prompts for image, video or website generators |
| `references/critique-rubric.md` | Reviewing a site, page, screenshot or creative |
| `references/psychology-evidence.md` | Checking a principle's evidence grade |
| `references/ethics-and-claims.md` | Before delivering anything |

## Workflow

### 1. Brief
- Use `briefs/<business>.md` or the brief in context. If a script-architect **visual handoff** exists, it is the primary input: the design serves that message.
- If none: ask the minimum viable brief questions (five at most). Proceed with `[ASSUMPTION]`s if told to.

### 2. Diagnose
In two to four lines:
- **The job:** which decision stage the asset owns and the one action it must get.
- **Traffic and awareness:** where visitors arrive from and what they already believe (message match).
- **Register:** the emotional tone that fits the buyer and price point (see `style-systems.md`).
- **The one thing the eye must land on first.**

### 3. Direct
- Choose a style direction. Default: derive it from the brief's audience and price point. When the business has no brand yet and the user wants a premium feel, offer the house **dark-luxury editorial** system in `style-systems.md`.
- Pull patterns from `patterns.md` by section job, not by what looks trendy.
- Be conventional in layout, distinctive in brand assets (prototypicality finding, `visual-psychology.md`).

### 4. Deliver — in the mode the user asked for
- **Direction:** a short visual direction with tokens and a section-by-section page spec (format in `spec-and-build.md`).
- **Build:** a working page (single-file HTML/CSS, or the user's framework) using real copy from the brief/script — never lorem ipsum. Copy gaps become visible `[NEED: …]` slots.
- **Prompt pack:** ready-to-run prompts for the user's tools (`prompt-templates.md`).
- **Critique:** score with `critique-rubric.md`; verdict first, then the three highest-impact fixes.

### 5. Annotate (default on; user can ask for "clean")
For each major decision: element → principle → evidence grade. Short. This builds the user's own judgment.

### 6. Check
- `critique-rubric.md` on your own output; fix anything below 4.
- Accessibility basics: contrast, target size, focus states, reduced motion, alt text.
- `ethics-and-claims.md`: no fake proof, no dark patterns, no copied trade dress.
- If you built a page and a browser is available (e.g. Playwright in Claude Code), render it at desktop and mobile widths and look at the screenshots before claiming it works.

## Output shape

```
**Diagnosis** — job · traffic/awareness · register · first focal point
**Direction** — style, tokens, and why it fits this buyer
**Deliverable** — spec / built page / prompts / critique
**Why it works** — element → principle → grade (skip if "clean")
**Open items** — [NEED]s, [ASSUMPTION]s, what to test first and its metric
```

## Principles that override everything

1. Copy and visuals carry one message. If the design and the script disagree, fix the brief.
2. Learn from the biggest companies' *principles*; never copy their logos, trade dress, photography, copy or proprietary fonts.
3. Clarity beats cleverness: a visitor should know what it is, who it's for and what to do within a few seconds.
4. Polish is a trust signal, not decoration — and whitespace is the cheapest premium signal there is.
5. Real proof only. A designed placeholder is labeled, never filled with a fake testimonial or logo.
6. The user's real data (analytics, heatmaps, tests) outranks every principle here.
