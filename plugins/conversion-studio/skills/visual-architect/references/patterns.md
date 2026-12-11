# Patterns — What the Strongest Product Companies Do, as Reusable Principles

These are observations of widely seen patterns on leading product and brand sites, plus what their public design systems document. Sites change often; treat descriptions as patterns, not current screenshots. **Take the principle; never copy the logo, trade dress, photography, copy or proprietary fonts.**

## Public design systems worth learning from

| System | Owner | Learn |
|---|---|---|
| Human Interface Guidelines | Apple | Hierarchy, restraint, touch target sizing, typography rhythm |
| Material Design 3 | Google | Token architecture, type roles (display / headline / title / body / label), motion and easing tokens, 8dp layout grid with 4dp increments |
| Carbon | IBM | Grid discipline (2x Grid), spacing scale, data-dense yet calm UI |
| Polaris | Shopify | Commerce patterns, merchant-facing content guidelines, voice and tone |
| Atlassian Design System | Atlassian | Content design, accessibility, component states |
| Primer | GitHub | Developer UI, density, color modes |
| Fluent | Microsoft | Depth, motion, cross-platform consistency |
| Lightning Design System | Salesforce | An early champion of design tokens in production |

What they share: **tokens** (named values for color, type, space, radius, motion), a small number of type roles, a strict spacing scale, components with every state defined (default, hover, focus, active, disabled, loading, error), and accessibility written into the spec, not bolted on.

## Recurring page patterns on leading product sites

| Pattern | Commonly seen on | Principle underneath | When to use |
|---|---|---|---|
| **Product as hero** — the real product UI or object is the hero image | Apple, Linear, Stripe, Figma | Concreteness, proof-by-showing; real images get looked at | Any product that looks good in use |
| **One idea per scroll section** — huge type, one claim, one visual | Apple product pages | Working memory, fluency, narrative pacing | Premium products with a story |
| **Action as hero** — the search bar or configurator *is* the hero | Airbnb, Booking-style marketplaces | Fitts's law, endowment through early input | When the first step is the value |
| **Logo wall under the hero** | Stripe, most B2B SaaS | Social proof, mere exposure | Cold B2B traffic, only real customers |
| **Bento grid of features** — varied-size cards, each one benefit | Apple, Linear, many SaaS | Common region, chunking, scan-ability | 4–8 features of uneven importance |
| **Interactive demo / live preview** | Stripe, Notion, Figma | Endowment, mental simulation | Software where trying beats telling |
| **Use-case or role navigation** — "for founders / for teams" | Notion, Slack, HubSpot | Self-relevance | Several distinct buyer types |
| **Tiered pricing with one highlighted tier** | Most SaaS | Defaults, anchoring, common region | 2–4 plans; highlight the true best fit |
| **FAQ as objection handling** | Widely | Two-sided messages, anxiety reduction | Always, built from real objections |
| **Sticky header CTA** | Widely | Fitts's law, ever-present next step | Long pages |
| **Editorial product isolation** — product alone on a quiet field, near-zero copy | Luxury fashion and watch houses | Space-to-product ratio, isolation | Premium, high-price, aesthetic goods |
| **Dark UI with restrained glow / gradients** | Linear, many developer tools | Contrast, focus, technical-premium register | Technical and premium digital products |
| **Founder / human face early** | Creator and service businesses | Faces, liking, trust | Personal-brand and service offers |

## Section patterns by job

**Hero (attention + qualification)**
- Headline (outcome + who), subhead (how / mechanism), one primary CTA, one secondary at most, one proof element (rating, logos, result).
- Visual: product in use, the result, or the founder — not abstract shapes.
- Message match with the ad or post that brought them.

**Problem (understanding)**
- Their words, short. A visual of the current painful state where possible.
- Skip or compress for most-aware traffic.

**Mechanism (belief)**
- Diagram, three-step visual, or before/after of the process. Name the mechanism.

**Proof (trust)**
- Specific testimonials with face, name, role and result; screenshots of real results (with permission); case study cards with the number first.
- Place proof beside the claim it supports.

**Offer and pricing (value)**
- Everything included, visualized (stack or checklist).
- Price after value. Anchor against the cost of the problem.
- One recommended option, visually isolated.

**Objections (anxiety)**
- FAQ accordion from the brief's objection table; guarantee badge near the CTA.

**Final CTA (action)**
- Restate outcome, single button, reassurance microcopy ("Cancel anytime", "Reply within 24h") — only if true.

## Checkout and form patterns

- Fewest fields possible; ask only for what's needed now.
- Show progress ("Step 2 of 3"); start with the easiest step.
- Inline validation with specific messages; never clear the form on error.
- Show the total price including fees before the payment step.
- Trust cues (guarantee, secure payment, support contact) beside the pay button.
- Guest checkout where possible; account creation after purchase.

## Ad creative and social patterns

- **First frame = hook:** face, motion or a surprising object; on-screen text of five to eight words.
- **Native look beats polished-ad look** on social feeds for many offers (banner blindness applies to video too) — test both.
- **Thumbnails:** one face with a clear emotion, one object, three words max, high contrast, readable at small size.
- **Carousels:** slide 1 = hook, slide 2 pays a partial gap, last slide = CTA. Consistent template so the account becomes recognizable.
- **Static ads:** one message, one visual, the offer, the CTA. Logo or distinctive asset in a consistent position.
