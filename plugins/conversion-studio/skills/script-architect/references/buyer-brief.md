# The Buyer Brief — Shared Contract Between Scripts and Visuals

The brief is what makes the scripts and the visuals pull in the same direction. Script Architect and Visual Architect both read it; either can create it. Save one per business, and one per offer if a business sells several things.

Save as: `briefs/<business-slug>.md` (or `briefs/<business-slug>--<offer-slug>.md`).

## Minimum viable brief

Do not block work on a perfect brief. If no brief exists, ask the user **at most five questions**, in this priority order, then proceed and mark everything else as an assumption:

1. What exactly are you selling, at what price, and what does the buyer get?
2. Who buys it? Describe one real recent buyer: their situation before buying and why they bought.
3. What action should this asset get (follow, reply, book a call, buy, sign up)?
4. What real proof exists (results, testimonials, numbers, credentials, demos)?
5. What do buyers hesitate about or object to most?

If the user says "just go", proceed with assumptions, list them at the top of the output, and mark them `[ASSUMPTION]`.

## Full brief template

```markdown
# Buyer Brief — <Business> / <Offer>
Last updated: <date> · Status: draft | confirmed

## 1. Offer
- What it is (one sentence a 12-year-old understands):
- Price and payment terms:
- What the buyer gets (deliverables):
- Mechanism — why it works when alternatives don't (the "unique mechanism"):
- Guarantee / risk reversal (only what the business will honor):

## 2. Proof inventory (real only — never invented)
| Proof | Type (result / testimonial / data / credential / demo / press) | Permission to use? | Source |
|---|---|---|---|

## 3. Buyer
- Who, specifically (role, situation, stage — not demographics alone):
- The moment they start looking (the trigger event):
- Jobs to be done — the four forces:
  - Push (what's painful about now):
  - Pull (what attracts them to the new):
  - Anxiety (what scares them about switching):
  - Habit (what keeps them where they are):
- Desired outcome, in their words (verbatim quotes from calls, DMs, reviews, comments):
- Identity they want ("I'm the kind of person who…"):
- Words they use for the problem / words they never use:

## 4. Market position
- Awareness level of the target audience for this asset (Schwartz):
  unaware | problem-aware | solution-aware | product-aware | most aware
- Market sophistication (1–5): how many similar promises have they already heard?
  1 = first to market, simple claim works · 2 = enlarge the claim · 3 = new mechanism needed
  4 = elaborate/improve the mechanism · 5 = identification with the buyer, not claims
- Alternatives the buyer considers (including doing nothing, DIY, hiring someone, a competitor):
- Why us over each alternative:

## 5. Objections (ranked by how often they kill deals)
| Objection | What's really behind it | Answer | Proof that answers it |
|---|---|---|---|

## 6. Message architecture
- Core message (one sentence):
- Three pillars that support it:
- The one thing the buyer must believe to buy:

## 7. Action
- Primary action:
- Friction in that action today (steps, fields, wait time):
- Next step after the action:

## 8. Voice
- Three adjectives:
- Sample of the owner's real writing or transcript:
- Words and phrases to use:
- Words and phrases to never use:

## 9. Visual direction
- Existing brand assets (logo, colors, type, photography):
- Emotional register (e.g. calm authority, high energy, quiet luxury):
- Distinctive assets to repeat everywhere:
- Reference sites or creatives — and the *principle* taken from each:

## 10. Constraints
- Platforms / channels:
- Regulated claims (income, trading, health, finance, endorsements):
- Budget / production limits:

## 11. Open questions and assumptions
- [ASSUMPTION] …
- [NEED] …
```

## How each awareness level changes the opening

| Awareness | What they know | Open with | Example opening |
|---|---|---|---|
| Unaware | Nothing about the problem | A story, identity or surprising observation they recognize | "Most agency owners don't realize Monday is where their margin goes." |
| Problem-aware | The pain, not the solutions | The pain, named precisely, in their words | "If you spend every Monday answering the same client emails…" |
| Solution-aware | Solutions exist, not yours | Your mechanism and why it differs | "Templates don't fix this. Routing does. Here's the difference." |
| Product-aware | Your product, not convinced | Proof, comparison, objection handling | "Here's what 37 agencies saw in their first 30 days." |
| Most aware | Ready, needs a reason now | The offer and the deal | "Founding rate closes Friday: $3,000, includes setup." |

Short-form social content usually targets unaware or problem-aware viewers. Landing pages reached from ads match the ad's awareness level. Sales calls usually start product-aware.

## Handoff rule

When Script Architect finishes a script, it appends a **visual handoff** (core message, emotional register, key proof, beat-by-beat visual cues). When Visual Architect designs a page or creative, it pulls copy slots from the brief and the script. Neither invents a message the brief doesn't support; if the brief is wrong, update the brief first.
