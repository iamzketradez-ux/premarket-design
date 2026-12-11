# Visual Psychology — How People See, Trust and Decide on a Screen

Evidence grades follow `psychology-evidence.md` (A replicated · B solid with conditions · C practitioner · D contested · X myth).

## First impressions

- **Judged in about 50 ms, and stable.** Visual appeal ratings after a 50 ms exposure correlated strongly with longer viewing (Lindgaard et al., 2006). **B.** The hero area decides whether the rest is read charitably.
- **Simple and prototypical wins.** Low visual complexity and high prototypicality (looks like the category) were rated most attractive at first sight (Tuch et al., 2012). **B.** → Conventional structure, distinctive brand assets.
- **Design look drives credibility.** "Design look" was the most-mentioned factor in how people judged web credibility (Fogg et al., 2003). **B.**
- **Beautiful reads as usable.** Attractive interfaces are perceived as easier to use (Kurosu & Kashimura, 1995; Tractinsky, 2000). **B.** Perception, not actual usability — still test the flow.

## Perception — Gestalt principles (A)

| Principle | Meaning | Use |
|---|---|---|
| Proximity | Close things read as a group | Space between groups > space within groups. Label sits closer to its field than to the previous one. |
| Similarity | Same look reads as same function | All primary buttons identical; links look like links |
| Common region | Things in a shared container group | Cards for pricing tiers, testimonial blocks |
| Figure-ground | The eye separates object from background | Product on clean field; CTA contrasts with its surround |
| Continuity | The eye follows lines and paths | Directional cues (gaze, arrows, layout flow) toward the CTA |
| Closure | The mind completes incomplete shapes | Partial reveals, cropped product hinting at more |

## Attention and hierarchy

- **Hierarchy tools, in order of strength:** size → contrast → position (top-left in left-to-right languages) → color → whitespace isolation → motion. Use as few as needed.
- **Isolation (Von Restorff), A:** one element that breaks the pattern gets noticed. Reserve the accent color for the primary action.
- **Scanning patterns, B:** on text-heavy pages people often scan in an F-shape, attending to the start of lines and headings; on well-structured pages they "layer-cake" scan headings (Nielsen Norman Group eye-tracking). → Front-load headings and first words; make headings carry the argument on their own.
- **Banner blindness, B:** users ignore things that look like ads, including real content styled like ads (Benway & Lane, 1998; NN/g). → Don't make your key offer look like a banner.
- **Faces and gaze, A/B:** faces draw the eye; gaze direction redirects it. A person looking toward the headline sends attention there.
- **Generic stock photos get ignored, B:** NN/g eye-tracking found users skip decorative stock imagery but look at photos with real information (actual people, actual product). → Real people and product, or nothing.

## Ease and effort

- **Processing fluency, A:** easy to read = judged truer and more likeable. Body text 16–20px on web, line length roughly 50–75 characters, line-height around 1.5 for body.
- **Fitts's law, A:** time to hit a target grows with distance and shrinks with size. Large CTAs, close to where the eye ends; full-width buttons on mobile.
- **Hick's law, A (lab) / C (pages):** fewer equal choices, faster decisions. One primary action per view; secondary actions visually quieter.
- **Working memory ≈ 4 chunks, A:** groups of 3–4 items. Long forms split into steps with a progress indicator (goal-gradient, B).
- **Cognitive load from motion:** purposeful motion orients; ambient motion distracts. Respect `prefers-reduced-motion`.

## Trust signals — where they go matters

- Proof next to the claim it supports, not in a distant "testimonials" section.
- Recognizable logos near the hero for cold traffic (borrowed familiarity — mere exposure, A).
- Specific testimonials with name, photo, role, result — similar to the target buyer (social proof + similarity, B).
- Security and guarantee cues next to the payment action, where anxiety peaks.
- Consistency: one type system, one spacing scale, aligned edges. Inconsistency reads as carelessness, and carelessness reads as risk.

## Value perception

- **Space-to-product ratio, B:** more empty space around a product raised perceived aesthetic value and willingness to pay (Sevilla & Townsend, 2016). Premium = space.
- **Anchoring, A:** the first number seen sets the reference. Show the cost of the problem or the high tier before the target price.
- **Round vs charm prices, B:** round for premium/feeling-based ($3,000), charm for value/reasoning-based ($2,997).
- **Pricing table defaults, A:** highlight and pre-select the plan most buyers should choose ("Most popular" only if true).
- **Decoy tiers, B- fragile:** test, don't assume.
- **Pain of paying, B:** show the price after the value is established, as cost per outcome or per month where honest, and with no surprise fees.

## Color — what's real

- **Contrast is functional, A:** it drives legibility and where the eye goes.
- **Hue meaning is cultural and contextual, C:** "blue = trust" and "red = urgency" are not universal. Color affects brand personality perceptions in context (Labrecque & Milne, 2012, B), but no hue "converts better" in general.
- **Distinctiveness matters more than meaning:** a consistent, ownable color across every touchpoint builds recognition (distinctive brand assets — Romaniuk, *Building Distinctive Brand Assets*, 2018, B/C).
- Practical palette: neutrals for 85–90% of the surface, one brand color, one accent reserved for action. Check contrast: 4.5:1 for body text, 3:1 for large text and UI components (WCAG 2.2 AA).

## Typography signals (C — practitioner consensus)

- High-contrast serifs and generous tracking on display type signal editorial and luxury; geometric and grotesk sans signal modern, technical, efficient; rounded sans signals friendly and approachable.
- Two families maximum. A display face for emotion, a text face for reading.
- Size contrast between display and body is itself a premium signal: large confident headlines, calm small body.

## Mobile realities

- Most social traffic arrives on phones: design mobile first, then scale up.
- Thumb zone: primary actions in easy reach at the bottom of the screen; sticky CTA after the hero scrolls away.
- Minimum target size 24×24 CSS px (WCAG 2.2 AA); 44×44 pt is Apple's recommended minimum and a safer default.
- Load speed is part of the design. Heavy hero videos cost the visitors you paid for; compress, lazy-load, and give a poster frame.
