# Prompt Templates — Image, Video and Website Generators

Fill from the buyer brief and the visual direction. Syntax differs by tool and changes often; the structure below transfers. When unsure of a tool's current parameters, write the prompt in plain language and note which parameters to add.

## Rules for every generation prompt

- Describe **techniques, eras, materials and lighting** — not "in the style of [living artist]" and not a real brand's look.
- No real logos, trademarks or a real person's likeness without their consent.
- Text inside images: keep to a few words and only in tools that render text reliably; otherwise add text in design afterwards.
- Generated "customer" or "testimonial" faces must never be presented as real customers.
- Keep a **style anchor** (same palette, lighting and lens language — or the tool's style/character reference feature) across a campaign so the brand stays recognizable.

## 1. Image prompt anatomy

```
[Subject + action] , [setting] , [composition / framing] , [camera + lens] , [lighting] , [color palette / grade] , [materials + texture] , [mood] , [negative space for text: where] , [aspect ratio]
Avoid: [list]
```

**Example — premium service hero (dark-luxury register)**
```
A founder in a charcoal knit sweater reviewing printed proofs at a dark walnut desk, late evening, quiet studio interior.
Composition: subject in the right third, large dark negative space on the left for a headline.
Camera: 50mm, shallow depth of field, eye level.
Lighting: single warm practical lamp, soft falloff, deep shadows.
Palette: near-black, warm bone, muted antique gold highlights; low saturation; fine film grain.
Mood: calm, deliberate, expensive.
Aspect ratio 16:9.
Avoid: visible logos, readable text, clutter, harsh flash, oversaturated color, smiling-at-camera stock pose.
```

**Product isolation (space-to-product ratio)**
```
<product> centered small in frame on a seamless <color> backdrop, 70% empty space, soft overhead key light with gentle gradient falloff, subtle contact shadow, studio product photography, 85mm, crisp detail on <material>. Aspect <ratio>. Avoid: props, reflections of the photographer, text, logos.
```

**Tool notes (verify against current docs)**
- Midjourney: parameters such as `--ar 16:9`, `--no <things>`, `--style raw` for less stylization, style reference via `--sref <image URL>`.
- Adobe Firefly: commercially-safe training is its selling point for client work; use its style/structure reference images.
- Ideogram and recent GPT-image / Imagen models: strongest at rendering short text in-image.
- Flux / Stable Diffusion: put the negative list in the dedicated negative-prompt field where supported.

## 2. Video prompt anatomy

```
Shot: [type — close-up / medium / wide] , [camera movement — slow push-in / handheld / static / orbit] , [duration]
Subject + action: [exactly what happens, in order]
Setting + time of day:
Lighting + grade:
Pacing + mood:
Audio (if the tool generates it): [ambience / sound effect / no music]
Avoid: [list]
```

**Hook shot example (first 2 seconds of an ad)**
```
Close-up, fast push-in, 2 seconds. A hand slams a thick stack of unopened invoices onto a dark desk; papers slide toward the camera. Night, single desk lamp, warm key with cool shadows, high contrast. Tense, abrupt. Audio: heavy paper thud, room tone. Avoid: faces, readable text, logos.
```

Plan a campaign as a **shot list** that mirrors the script-architect beats: one prompt per beat, same lighting and grade language in each.

## 3. Website / app builder prompt (v0, Lovable, Bolt, Framer AI, Claude artifacts)

```
Build a single landing page for <business>, selling <offer> to <buyer>. The single goal is <action>.

Visual direction: <register>. Tokens:
- Colors: bg <hex>, surface <hex>, text <hex>, muted <hex>, accent <hex> (accent only on primary CTA and small details)
- Type: display <font>, text <font>; display size clamp(<min>, <vw>, <max>); body 17px / 1.6
- Spacing: 8px scale; section padding <value> desktop / <value> mobile
- Radius: <value>. Motion: <durations>, ease-out, disabled under prefers-reduced-motion

Sections in order (use this exact copy; do not invent any other):
1. Hero — headline: "<…>" · subhead: "<…>" · CTA: "<…>" · proof: "<…>"
2. <section> — <copy>
…

Requirements:
- Mobile-first, responsive at 390px and 1440px; sticky CTA on mobile after the hero.
- Semantic HTML, one h1, visible focus states, WCAG AA contrast (4.5:1 body).
- Where copy or proof is missing, render a visible placeholder "[NEED: …]" — never invent testimonials, logos, numbers or ratings.
- No stock-photo placeholders with fake people; use neutral blocks labeled with the photo needed.
- Layout conventional for the category; distinctiveness comes from type, color and imagery.
```

## 4. Ad creative brief (for a designer or a generator)

```
Objective: <action> · Audience + awareness: <…> · Placement + size: <…>
Single message: <one sentence>
Hook (first frame / headline): <…>
Proof element: <real proof>
Visual: <subject, composition, register>
Text on creative: <max 8 words>
CTA: <…>
Distinctive asset in a consistent position: <…>
Variants to test: <one variable only — e.g. hook image A vs B>
Avoid: <fake urgency, unpermitted logos, clutter>
```

## 5. Thumbnail / cover prompt

```
<One person> with a clear <specific emotion> expression, looking at <object/text area>, tight framing, <one object that represents the topic>, bold high-contrast lighting, background simplified to <one color>, space on <side> for 2–3 words of text added later. Readable at very small size. Aspect 16:9 (or 9:16 / 4:5 for covers).
```

## 6. Brand moodboard prompt set

Generate 6–9 images with one shared style anchor to test a visual direction before committing:
- 2 × hero scenes (the buyer's world, aspirational)
- 2 × product or service details (materials, textures, hands at work)
- 1 × founder / human portrait in the register
- 1 × abstract texture for backgrounds
- 1 × social post layout reference
Same palette, lens and lighting language in every prompt.
