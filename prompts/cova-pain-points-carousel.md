# COVA: Pain-Point Carousel Prompt

**Interpreted as**
- 10-slide Instagram carousel, 4:5 (1080 × 1350), for nomads and expats first, any traveller second.
- Pain is the hero: one pain per slide in the viewer's own words, then one quiet line of relief. Feature names stay hidden until the turn slide.
- Built in the COVA brand look (violet dusk, stressed vs calm, frosted glass cards, white headline with one violet word) and the COVA playbook rules: start on the viewer, open a loop on slide 1, a progress counter, literal objects, real figures only, one-keyword CTA, waitlist only.
- Written for ChatGPT image generation (the tool behind the COVA posters). Works in other image tools with the same text.

**Levers built in:** identity callout + curiosity gap (slide 1) · numbered list as an open loop with a counter (01/07) · naming the pain in the viewer's words before the answer · the stressed and calm states side by side (contrast) · real figures with the source printed (concreteness + credibility) · product revealed late, as relief · comment keyword plus save as low-friction CTAs.

---

## The prompt

Paste into ChatGPT. It will make slide 1; reply "next" for each following slide.

```
You are an art director and designer making an Instagram carousel for COVA, an AI assistant for travelling and living abroad. You will produce 10 slides, one image per message. Make slide 1 now. After each slide, wait for me to say "next".

FORMAT
- Each slide 1080 x 1350 px, portrait 4:5.
- Keep a 90 px safe margin on all sides. Nothing important touches the edges.

THE STORY
This carousel is about the problems people face when living abroad, not about features. Each pain slide names one problem in the viewer's own words, shows it as a real moment, and ends with one small line of relief. COVA's name and features only appear on slide 9.

BRAND SYSTEM (identical on every slide)
- Palette: night base #130A25, darkest #070310, deep purple #34245E, mid purple #6E4EAD, glow #8E45D1, lavender highlight #9E6DDD, accent violet #9E4EFB. Text is white. No other colours except warm sunset light kept low near the horizon.
- Photography: realistic photo of real-looking people in real places abroad at dusk, graded toward purple: violet clouds, dark violet ground, deep shadows. Shot on a 35mm lens at eye level, natural expressions, no stock-photo smiling at the camera.
- Problem state: the person looks stressed or unsure. White handwritten notes and hand-drawn arrows float around them, like marker on glass.
- Calm state (slide 9 only, and small glass cards on pain slides): a soft violet glow ring around the person; frosted glass cards with a thin line icon, a short label and a check mark.
- Headline: heavy white geometric sans-serif, large, left aligned in the top third. Exactly one key word in accent violet #9E4EFB, with a hand-drawn violet underline under that word.
- Top bar on every slide: small COVA four-pointed star mark and the word COVA top left; the handle [HANDLE] top right, small, 60% white.
- Pain slides only: a small counter top right under the handle, e.g. "01 / 07", in a thin outlined violet pill.
- Relief line: at the bottom, inside one small frosted glass card with a violet check mark. Regular weight, white.
- Source line, where a figure is shown: tiny, 50% white, under the relief card.
- Same grid, same headline position, same type sizes on every slide, so the set looks like one system.

TEXT RULES
- Render the text exactly as written below. Do not add, change, or translate any words. Do not add any other numbers, prices, ratings, logos or claims.
- No em dashes anywhere.
- If any text renders incorrectly, redo the slide before moving on.

SLIDES

Slide 1 (hook)
- Small letterspaced line above the headline: FOR NOMADS • EXPATS • LONG STAYS
- Headline: "7 problems nobody warns you about when you live abroad" with "nobody" in violet, underlined.
- Visual: a person at dusk on a city street abroad, phone in one hand and a crumpled receipt in the other, seen from behind and slightly to the side, looking at the city. Seven small white handwritten question marks drift around them.
- Bottom: a small white arrow and the words "Swipe" in letterspaced caps.

Slide 2 (01 / 07)
- Headline: "Is this the real price, or the tourist price?" with "tourist" in violet.
- Visual: night, a taxi at an airport rank, a driver's hand showing a phone with "€50" large on the screen. The traveller holds their bag, unsure. Handwritten note with an arrow to the phone: "Fair??"
- Relief card: "Usual taxi from Lisbon airport: €10 to €23."
- Source line: "COVA Lisbon price list, checked Dec 2026"

Slide 3 (02 / 07)
- Headline: "What will a month here actually cost?" with "month" in violet.
- Visual: a person at a café table at dusk with a laptop and a notebook full of crossed-out sums. Handwritten notes: "rent?", "food?", "transport?" with arrows.
- Relief card: "Same city, same month: €1,930 or €5,745. It depends how you live."
- Source line: "COVA Lisbon cost of living, checked Dec 2026"

Slide 4 (03 / 07)
- Headline: "How many days do I have left here?" with "days" in violet.
- Visual: an open passport on a bed next to a paper wall calendar with days crossed out in marker, the person counting on their fingers. Handwritten note: "wait, which day did I land?"
- Relief card: "Your days in each country, counted, with a reminder before the limit."
- Source line (instead of a figure): "A planning guide, not legal advice."

Slide 5 (04 / 07)
- Headline: "Where did my money go this month?" with "money" in violet.
- Visual: a wallet spilling coins and notes of different currencies onto a table, a phone showing a banking app, a second phone showing a currency converter. Handwritten symbols € $ ฿ ₫ floating with arrows pointing in different directions.
- Relief card: "Spending, bills and income in one place, in any currency."

Slide 6 (05 / 07)
- Headline: "Four apps, and none of them talk to each other." with "none" in violet.
- Visual: four phones laid out in a row on a dark table: a notes app, a currency converter, a map full of pins, a bank app. Handwritten arrows between them end in question marks.
- Relief card: "One place for the trip, the money and the days."

Slide 7 (06 / 07)
- Headline: "The chatbot gave good advice. Then it forgot." with "forgot" in violet.
- Visual: a laptop showing a long generic chat window that is fading out, like text dissolving into mist. The person rubs their forehead. Handwritten note: "I already told you my budget…"
- Relief card: "An assistant that remembers your trip, budget and stays."

Slide 8 (07 / 07)
- Headline: "Where do locals actually go?" with "locals" in violet.
- Visual: a crowded tourist square on one side; on the other, a quiet side street with a small warmly lit local spot and a few people. Handwritten arrow from the crowd to the side street: "this way?"
- Relief card: "Real spots, posted by people who live there."

Slide 9 (the turn)
- Small letterspaced line: CONTEXT-ORIENTED VIRTUAL ASSISTANT
- Headline: "One assistant for all seven." with "seven" in violet.
- Visual: background flips to a full violet glow. The same person from slide 1, now calm, phone in hand, wrapped in a soft violet glow ring. Six frosted glass cards float around them, each with a thin line icon and a check mark, labelled exactly: "Price Check", "Cost of living", "Visa Days", "Money", "Trip plans", "City Discovery".
- Bottom: a row of four small line icons with thin dividers, labelled "Plan", "Prices", "Money", "Days".

Slide 10 (call to action)
- Headline: "Comment COVA to join the waitlist." with "COVA" in violet, underlined.
- Second line, smaller: "Save this for your next move."
- Visual: night base with violet glow, the COVA star mark large and centered above the headline, no people.
- Outlined violet pill button at the bottom with an arrow: "Join the waitlist"
- Tiny footer line: "Plans and researches trips. Does not book flights or stays."
```

---

## Notes

- **Every figure is real:** €50 quote vs €10 to €23 usual taxi, and €1,930 vs €5,745 a month, both from COVA's Lisbon data in the playbook (checked Dec 9, 2026). Recheck them before posting.
- **Replace `[HANDLE]`** with COVA's Instagram handle before running.
- **AI-made people are illustrations,** not COVA users. Never caption them as customers.
- **If text keeps breaking** in ChatGPT, generate the slides without text ("no text in the image") and add the copy in Canva or Figma with the same type rules. Exact text is the one thing image models still get wrong most often.
- **Caption draft** (plain, no em dashes):
  > Living abroad is easy to start and hard to run. The price you're quoted, what the month will cost, how many days you have left, where the money went. Which one hits hardest for you? Comment COVA to join the waitlist.
