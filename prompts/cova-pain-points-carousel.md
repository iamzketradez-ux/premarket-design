# COVA: Pain-Point Carousel Prompt (for the Claude chat that builds COVA)

**Interpreted as**
- 6-slide Instagram carousel, 4:5 (1080 × 1350), for nomads and expats first, any traveller second.
- Built by Claude in the COVA build chat as code (HTML/CSS slides exported to PNG), so text is pixel-exact, colors match the app, and each slide can show COVA's real screens.
- Each pain slide has four layers: the question in their head, the exact moment it hurts, what it costs them, and what COVA does about it.
- COVA brand look and playbook rules: violet night base, stressed vs calm, frosted glass cards, white headline with one violet underlined word, real screens in a phone frame, literal objects, handwritten notes, real figures only, one-keyword CTA, waitlist only.

**Levers built in:** identity callout + open loop ("number 3 can cost you more than money") · counter 01 / 04 · each pain as a moment the viewer has lived · a cost line that makes the loss concrete · real figures with the source printed · product shown working (real screen) before it's named · last slide answers "why not just ChatGPT?" · comment keyword + save.

---

## The prompt

Paste into the Claude chat (or Claude Code session) where COVA is built.

```
Build a 6-slide Instagram carousel for COVA (@cova.abroad) as code, then export each slide as a PNG.

OUTPUT
- A folder marketing/carousel-pain-points/ (or the closest equivalent in this project) containing:
  - slides.html: all 6 slides, each exactly 1080 x 1350 px, stacked vertically for preview.
  - slide-1.png … slide-6.png at exactly 1080 x 1350.
  - caption.txt with the caption at the end of this prompt.
- If you can run a browser here (e.g. Playwright), render and export the PNGs yourself, then look at every PNG before telling me it's done. If you can't, give me slides.html and tell me plainly that the PNGs still need exporting.
- If this chat can't write files, build it as one HTML artifact instead.

USE WHAT THIS PROJECT ALREADY HAS
- Use COVA's own design tokens, fonts, components and the four-pointed star logo asset from this codebase.
- Each pain slide shows the real COVA screen for that feature inside a phone frame, with sample data: render the actual component if you can, otherwise recreate it faithfully from the code. Don't invent screens or features COVA doesn't have.
- Figures: take them from COVA's own price and cost-of-living data. The copy below uses the Lisbon taxi range (€10 to €23) and the Lisbon month (€1,930 or €5,745), checked Dec 9, 2026. Check them against the current data. If anything differs, use the data, update every line that depends on it (including "Up to €40", which is €50 minus the low end), and tell me what changed.

BRAND SYSTEM (identical on every slide)
- Palette: night base #130A25, darkest #070310, deep purple #34245E, mid purple #6E4EAD, glow #8E45D1, lavender highlight #9E6DDD, accent violet #9E4EFB. Text white. If the codebase tokens differ slightly, use the codebase.
- Background: night violet gradient with a soft #8E45D1 glow behind the phone, subtle film grain.
- Problem state (pain slides): handwritten white notes and hand-drawn arrows (a handwriting web font such as Caveat, slightly rotated) pointing at the problem, like marker on glass.
- Literal object for each pain, drawn as a clean line illustration in white and lavender (SVG): taxi, lease, passport, wallet. Every noun gets its object.
- Calm state (slide 6): a violet glow ring, frosted glass cards (backdrop blur, 1px white border at 12% opacity, thin line icon, label, check mark).
- Top bar on every slide: star mark + "COVA" top left; "@cova.abroad" top right, small, 60% white.
- Pain slides only: counter "01 / 04" under the handle, in a thin outlined violet pill.

TEXT LAYOUT ON PAIN SLIDES (same positions on every pain slide)
1. Headline: heavy white geometric sans, ~76 px, left aligned in the top third, max 3 lines. Exactly one key word in #9E4EFB with a hand-drawn violet underline (SVG stroke).
2. Moment line: under the headline, ~30 px, 80% white, max 2 lines.
3. Phone frame with the real COVA screen, right side or center, with the handwritten notes and the object around it.
4. Cost line: small letterspaced violet label "WHAT IT COSTS YOU", then one white line ~30 px.
5. Relief card at the bottom: frosted glass, violet check mark, small violet feature label, one white line.
6. Source line where a figure is shown: ~18 px, 50% white, under the relief card.

TEXT RULES
- Use the copy below exactly. Don't add numbers, ratings, testimonials or claims.
- No em dashes anywhere.
- Check that nothing overflows, overlaps the phone, or sits outside a 90 px safe margin. Body text contrast at least 4.5:1.

SLIDES

Slide 1 (hook)
- Small letterspaced line: FOR NOMADS • EXPATS • LONG STAYS
- Headline: "4 problems nobody warns you about when you live abroad" ("nobody" in violet, underlined)
- Line under it: "Number 3 can cost you more than money."
- Visual: no phone. Four small line objects (taxi, lease, passport, wallet) floating in a loose arc in the glow, each with a handwritten question mark.
- Bottom right: "Swipe" in letterspaced caps with a hand-drawn arrow.

Slide 2 (01 / 04): the tourist price
- Headline: "Was that the real price, or the tourist price?" ("tourist" in violet)
- Moment line: "You land tired, the driver says €50, and you pay because you don't know the usual."
- Phone: COVA Price Check for an airport taxi in Lisbon, showing the usual range.
- Handwritten note with an arrow to a taxi illustration holding a "€50" sign: "Fair??"
- Cost line: "Up to €40 gone on the first ride. You only find out later."
- Relief card, label "PRICE CHECK": "The usual local price of anything, before you pay. Lisbon airport taxi: €10 to €23."
- Source line: "COVA Lisbon price list, checked Dec 2026"

Slide 3 (02 / 04): the real cost of a month
- Headline: "The rent fit your budget. The month didn't." ("month" in violet)
- Moment line: "You priced the apartment. Then food, transport, coworking and everything else showed up."
- Phone: COVA cost of living for Lisbon, showing the lifestyle levels.
- Handwritten notes around a lease illustration: "rent ✓", "food?", "transport?", "everything else?"
- Cost line: "Same city, same month: €1,930 or €5,745. The gap is how you live."
- Relief card, label "COST OF LIVING": "What a month really costs at your lifestyle, before you sign a lease."
- Source line: "COVA Lisbon cost of living, checked Dec 2026"

Slide 4 (03 / 04): the days
- Headline: "How many days do you have left here? Be honest." ("days" in violet)
- Moment line: "Entry stamps, a border run, two countries, and a rule you half remember."
- Phone: COVA Visa Days with sample data, days counted per country and a reminder.
- Handwritten note next to an open passport with stamps: "wait, which day did I land?"
- Cost line: "Get it wrong and it can cost you more than money."
- Relief card, label "VISA DAYS": "Your days in each country, counted, with a reminder before the limit."
- Source line: "A planning guide, not legal advice."

Slide 5 (04 / 04): the money
- Headline: "Where did the money go this month?" ("money" in violet)
- Moment line: "Rent in one currency, income in another, cash in a third, and apps that never agree."
- Phone: COVA Money with sample data, balances, bills, income and a currency conversion.
- A wallet illustration spilling coins, with handwritten € $ ฿ ₫ and arrows pointing in different directions.
- Cost line: "You only see the full picture when the month is already gone."
- Relief card, label "MONEY": "Balances, bills, income and conversion in one place, next to your travel spending."

Slide 6 (the turn and the call to action)
- Background flips: full violet glow, no handwritten notes, calm.
- Small letterspaced line: CONTEXT-ORIENTED VIRTUAL ASSISTANT
- Headline: "One assistant that remembers all of it." ("remembers" in violet, underlined)
- Line under it: "A chatbot gives advice and forgets it. COVA keeps your prices, your month, your days and your money, and updates them when you ask."
- Visual: the phone centered in a violet glow ring showing COVA's main chat or home screen, with four frosted glass cards around it, each with a line icon and check mark, labelled exactly: "Price Check", "Cost of living", "Visa Days", "Money".
- Outlined violet pill at the bottom with an arrow: "Comment COVA to join the waitlist"
- Under it, small: "Save this for your next move."
- Tiny footer: "Plans and researches trips. Does not book flights or stays."

CAPTION (save to caption.txt)
Living abroad is easy to start and hard to run. The price you're quoted, what the month really costs, how many days you have left, where the money went. Which one hits hardest for you? Comment COVA to join the waitlist, and save this for your next move.

WHEN DONE
Show me the 6 PNGs, list any figure you changed and why, and list anything you couldn't render from the real app.
```

---

## Notes

- **Why code instead of an image generator:** exact text every time, the real COVA colors and screens, and slides you can edit in seconds. The trade-off: no photographic people. If you want photos, generate them separately and ask the build chat to place them behind the phone.
- **Figures:** the €50 quote, the usual €10 to €23, "up to €40" and €1,930 vs €5,745 come from COVA's Lisbon data (checked Dec 9, 2026). The prompt makes the build chat recheck them against the app's own data.
