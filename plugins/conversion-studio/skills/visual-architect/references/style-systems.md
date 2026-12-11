# Style Systems — Registers, Tokens and the House Style

## Pick the register from the buyer, not from taste

| Register | Fits | Visual language |
|---|---|---|
| **Quiet luxury / editorial** | High price, aesthetic or status purchases, premium services, personal brands with taste | Dark or bone neutrals, serif display, vast space, real photography, slow motion, minimal copy |
| **Technical premium** | Software, finance, trading tools, developer products | Dark UI, precise grotesk, product UI as hero, data visuals, subtle glow, tight grid |
| **Warm trust** | Health, family, local services, coaching for non-technical buyers | Light warm neutrals, rounded sans, faces, soft shapes, plain language |
| **High energy** | Impulse purchases, youth audiences, events, entertainment | Bold color, heavy type, motion, cutouts, sticker-like elements |
| **Institutional** | B2B enterprise, legal, regulated industries | Light, blue-grey neutrals, structured grids, documentation feel |

Mismatch is costly: luxury styling on a low-price impulse offer reads as overpriced; high-energy styling on a $10,000 service reads as cheap.

## Token structure (use for every build or spec)

Define primitives, then semantic tokens that reference them. Components use only semantic tokens.

```json
{
  "color": {
    "primitive": { "ink-950": "#0B0B0C", "ink-900": "#121214", "bone-100": "#EDE8E0", "gold-400": "#C2A36B" },
    "semantic": {
      "bg": "{color.primitive.ink-950}",
      "surface": "{color.primitive.ink-900}",
      "text": "{color.primitive.bone-100}",
      "text-muted": "rgba(237,232,224,0.64)",
      "accent": "{color.primitive.gold-400}",
      "border": "rgba(237,232,224,0.12)"
    }
  },
  "type": {
    "family": { "display": "<serif>", "text": "<sans>" },
    "scale": { "display": "clamp(3rem, 7vw, 6.5rem)", "h1": "clamp(2.25rem, 4.5vw, 4rem)", "h2": "clamp(1.75rem, 3vw, 2.75rem)", "body": "1.0625rem", "small": "0.875rem", "label": "0.75rem" },
    "leading": { "tight": 1.05, "heading": 1.15, "body": 1.6 },
    "tracking": { "display": "-0.02em", "label": "0.14em" }
  },
  "space": { "1": "4px", "2": "8px", "3": "12px", "4": "16px", "6": "24px", "8": "32px", "12": "48px", "16": "64px", "24": "96px", "32": "128px", "48": "192px" },
  "radius": { "none": "0", "sm": "2px", "md": "6px", "pill": "999px" },
  "motion": { "fast": "160ms", "base": "280ms", "slow": "600ms", "ease-out": "cubic-bezier(0.16, 1, 0.3, 1)" }
}
```

Spacing follows a 4/8px scale. Type uses a modular scale with fluid `clamp()` for display sizes. Motion durations come in three steps only.

## House style — Dark-Luxury Editorial

The default when a business has no brand and wants a premium register. Adapt to the brief; never apply blindly.

**Color**
- Background near-black, not pure black (`#0B0B0C`–`#141416`): pure black with pure white text can cause glare and smearing for some readers (C).
- Text warm off-white (bone, ivory), body at about 85–90% opacity equivalent, muted text at about 60–65%.
- One accent: muted metallic (antique gold, champagne, oxidized bronze) or one deep jewel tone. Used for the primary action, rules and tiny details only.
- Verify every pair: 4.5:1 for body text, 3:1 for large text and UI components.

**Type**
- Display: a high-contrast serif (licensed or open-source — e.g. from Google Fonts: Cormorant Garamond, Playfair Display, Bodoni Moda, Fraunces; or a licensed foundry face).
- Text: a neutral grotesk (e.g. Inter, Manrope, Neue Haas-style alternatives that are properly licensed).
- Labels in small caps or uppercase with wide tracking. Headlines large and confident, body small and calm.
- Never use proprietary platform fonts (e.g. Apple's SF Pro) on a website: their licenses restrict use.

**Layout**
- Generous margins; section padding 128–192px on desktop.
- Editorial asymmetry: a 12-column grid with content often spanning 5–7 columns, offset. Conventional reading order preserved.
- Hairline rules (1px, low-opacity) instead of boxes. Few cards; when used, flat with subtle borders.
- Product or person isolated on a quiet field (space-to-product ratio).

**Imagery**
- Real photography, graded low saturation with deep shadows and warm highlights; film-like grain optional.
- One subject per image. Negative space in the frame for type.
- No generic stock, no 3D blobs, no clip-art icons. Icons, if any, thin-line and consistent.

**Motion**
- Slow and deliberate: 400–700ms reveals with a strong ease-out; small vertical offsets (8–16px) plus opacity.
- No bouncing, no parallax overload. Everything disabled under `prefers-reduced-motion`.

**Copy register**
- Short. Declarative. Fewer adjectives. Let space and image carry emotion.

**What breaks it:** more than one accent color, crowded sections, badges and stickers everywhere, fake urgency banners, stock photos, rounded bubbly components, emoji in headlines.

## Building a brand system for a business

1. Extract existing assets (logo, colors, fonts, photography) — keep what's recognizable.
2. Choose the register from the table above.
3. Define 2–3 **distinctive assets** to repeat everywhere (a color, a framing device, a typographic treatment, a sonic or verbal signature).
4. Write tokens (primitives → semantic).
5. Specify core components with all states: button, link, input, card, nav, testimonial, pricing tier, FAQ item.
6. Write five usage rules and five never-do rules.
7. Deliver as a one-page system doc plus a tokens file.
