# Spec and Build — From Brief to a Working Page

## Page spec format (Direction mode)

```markdown
# Page Spec — <Business> / <Page>
Goal action: <one> · Traffic: <source + awareness> · Register: <register>

## Tokens
<link or inline token JSON — see style-systems.md>

## Sections
| # | Section | Job (decision stage) | Copy slot (from brief/script) | Visual | Principle (grade) | CTA |
|---|---|---|---|---|---|---|
| 1 | Hero | Attention + qualify | H: … / Sub: … | Product in use, right 7 cols | Prototypicality (B), isolation (A) | Primary |
| 2 | Proof bar | Trust | 5 client logos [NEED: confirm permission] | Monochrome logos, 40% opacity | Mere exposure (A) | — |
| … | | | | | | |

## Components and states
<button, input, card, pricing tier, FAQ — default/hover/focus/active/disabled/loading/error>

## Responsive
<mobile-first notes: order changes, sticky CTA, image crops>

## Accessibility
<contrast pairs checked, focus order, alt text plan, reduced motion>

## Test plan
<one primary hypothesis, the metric, minimum traffic before deciding>
```

## Build mode — rules for a working page

**Output:** a single self-contained HTML file unless the user names a framework (React/Next.js, Tailwind, Webflow, Framer, Shopify theme). Save it where the user can open it, and offer to publish it as a shareable page if publishing tools are available.

**Structure**
- Semantic HTML: `header`, `nav`, `main`, `section` with headings in order, `footer`. One `h1`.
- CSS custom properties generated from the tokens; no hard-coded colors or sizes in components.
- Mobile-first CSS; layout with grid/flex; fluid type with `clamp()`.
- No external dependencies except web fonts (with `font-display: swap` and fallbacks).

**Content**
- Real copy from the brief or the script-architect output. No lorem ipsum.
- Missing content → visible, styled placeholder: `[NEED: client testimonial with name, role, result]`.
- No fabricated logos, testimonials, numbers or ratings — even as "examples".
- Images: the user's assets, or neutral placeholders with exact descriptions of the photo needed (plus an image-generation prompt from `prompt-templates.md`).

**Interaction and motion**
- Visible focus states on every interactive element.
- Reveals with `IntersectionObserver` or CSS only; all motion wrapped in `@media (prefers-reduced-motion: no-preference)`.
- Buttons are `<button>` or `<a>` with real targets; forms have labels.

**Performance**
- Images with width/height, `loading="lazy"` below the fold, modern formats.
- Hero video only with a poster image, muted, `playsinline`, and a compressed source.

**Verify before claiming it works**
- If a browser is available (Playwright/Chromium in Claude Code), render at 390px and 1440px widths, look at the screenshots, and fix overlaps, overflow and contrast problems.
- Check: no horizontal scroll on mobile, CTA visible in the first viewport, focus order sensible, all `[NEED]` slots listed in the open items.
- If no browser is available, say the page was not visually checked.

## Starter skeleton

```html
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title><Page title — outcome for buyer></title>
<meta name="description" content="<one-sentence value proposition>">
<style>
:root{
  --bg:#0B0B0C; --surface:#121214; --text:#EDE8E0; --text-muted:rgba(237,232,224,.64);
  --accent:#C2A36B; --border:rgba(237,232,224,.12);
  --font-display: "Cormorant Garamond", Georgia, serif;
  --font-text: "Inter", system-ui, sans-serif;
  --s-4:16px; --s-8:32px; --s-16:64px; --s-32:128px;
  --ease: cubic-bezier(.16,1,.3,1);
}
*{box-sizing:border-box;margin:0}
body{background:var(--bg);color:var(--text);font:400 1.0625rem/1.6 var(--font-text);-webkit-font-smoothing:antialiased}
.wrap{max-width:1240px;margin:0 auto;padding:0 clamp(20px,5vw,64px)}
h1,h2{font-family:var(--font-display);font-weight:400;letter-spacing:-.02em;line-height:1.05}
h1{font-size:clamp(2.75rem,7vw,6.5rem)}
.label{font-size:.75rem;letter-spacing:.14em;text-transform:uppercase;color:var(--text-muted)}
.btn{display:inline-block;padding:16px 28px;background:var(--accent);color:#0B0B0C;text-decoration:none;font-weight:500;min-height:48px}
.btn:focus-visible{outline:2px solid var(--text);outline-offset:3px}
section{padding:clamp(80px,12vw,192px) 0;border-top:1px solid var(--border)}
.need{border:1px dashed var(--accent);color:var(--accent);padding:var(--s-4);font-size:.875rem}
@media (prefers-reduced-motion:no-preference){
  .reveal{opacity:0;transform:translateY(12px);transition:opacity .6s var(--ease),transform .6s var(--ease)}
  .reveal.in{opacity:1;transform:none}
}
</style>
</head>
<body>
<header class="wrap"><!-- wordmark + one nav CTA --></header>
<main>
  <section class="wrap" aria-labelledby="hero-h"><!-- hero --></section>
  <!-- sections from the page spec, in order -->
</main>
<footer class="wrap"><!-- legal, disclosures, contact --></footer>
<script>
const io=new IntersectionObserver(es=>es.forEach(e=>{if(e.isIntersecting){e.target.classList.add('in');io.unobserve(e.target)}}),{threshold:.15});
document.querySelectorAll('.reveal').forEach(el=>io.observe(el));
</script>
</body>
</html>
```
