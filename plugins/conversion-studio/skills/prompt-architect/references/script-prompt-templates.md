# Prompt Templates — Reusable Prompts for Scripts and Research

When the user asks for prompts (to reuse later, give to a team, or run in another tool), fill these with the buyer brief. Every prompt below carries the same guardrails, because the receiving model won't have this skill's references.

## Anatomy of a strong prompt

1. **Role and goal** — who the model is and the single outcome wanted.
2. **Context** — the brief, pasted or summarized (offer, buyer, awareness, objections, proof, voice).
3. **Task** — the exact deliverable, with format.
4. **Constraints** — voice, length, banned words, honesty rules.
5. **Quality bar** — how the output will be judged.
6. **Output format** — exact structure so it's usable without editing.

## Guardrail block (append to every prompt)

```
Rules:
- Use only facts, numbers, results and testimonials given in the context. If something is missing, write [NEED: description] — never invent it.
- Do not invent studies, statistics or quotes.
- No fake urgency, fake scarcity or manipulative pressure tactics.
- Keep the owner's voice: <3 voice adjectives>. Never use: <banned words>.
```

## 1. Hook generator

```
You are a direct-response copywriter specializing in short-form video hooks.

Context:
- Offer: <offer + price>
- Audience: <specific buyer + situation>
- Awareness level: <level>
- Core message of this video: <one sentence>
- Buyer's words for the problem: <verbatim phrases>
- Real proof available: <list>

Task: Write 10 hooks for this video, each using a different mechanism from this list: specific curiosity gap, contrarian claim, specific number, identity call-out, cost of inaction, in medias res story, proof first, comparison, mistake/warning, question they're already asking.

For each hook give: the spoken first line (under 15 words) · on-screen text (under 8 words) · the first-frame visual · the mechanism · why it fits this audience.

Then rank the top 3 for this audience and awareness level and explain the ranking.

<guardrail block>
```

## 2. Short-form script

```
You are a scriptwriter for short-form video who writes for the ear.

Context: <brief summary>
Hook to use: <chosen hook>
Length: <seconds>
Goal action: <follow / comment keyword / link / DM>

Task: Write the script using Hook → Tension → Value → Payoff → CTA.
Format as a table: time | spoken line | on-screen text | visual/shot.
Sentences under 15 words. One idea only. Add a re-hook at each beat change. Deliver the payoff before the final 20% of the video. End on the strongest line, then the CTA.

<guardrail block>
```

## 3. Voice-of-customer mining (run on pasted reviews, comments, transcripts)

```
You are a customer research analyst.

Below are raw customer texts (reviews, comments, call transcripts, DMs) about <category/offer>.

Task: Extract and tally:
1. Trigger events (what made them start looking)
2. Pains — in their exact words
3. Desired outcomes and identity
4. Failed alternatives and why they failed
5. Anxieties about buying
6. Objections
7. Recurring phrases worth using verbatim

For each item: frequency count, 2–3 verbatim quotes with their source line. Rank by frequency. Mark anything you infer (rather than read directly) as INFERENCE. Do not paraphrase quotes or merge them.

Texts:
<paste>
```

## 4. Competitor messaging teardown

```
You are a positioning strategist.

Below are competitor landing pages / ads for <category>.

Task: For each competitor, extract: core promise, mechanism claimed, proof used, offer and price, target awareness level, and the market-sophistication stage they're playing at (Schwartz, 1–5).
Then: list what every competitor says (table stakes), what nobody says (whitespace), and propose 3 positioning angles for <our offer> with the trade-off of each. Recommend one and explain.

Only describe what is actually on the pages. Mark inferences.

<paste or links>
```

## 5. Sales call script

```
You are a sales coach trained in SPIN, Motivational Interviewing and tactical empathy.

Context: <brief: offer, buyer, top objections with answers and proof, decision process>

Task: Write a call guide (not a word-for-word monologue):
1. Opening with an up-front contract
2. Discovery question bank grouped as Situation / Problem / Implication / Need-payoff / Four forces / Decision process — with a follow-up question under each
3. A summary template the rep fills with the buyer's words
4. Prescription: how to map the offer to what the buyer said
5. Objection handlers for: <list> — each with clarify, isolate, answer-with-proof, confirm
6. Close and next-step language

No pressure tactics. "No" must be an acceptable outcome.
<guardrail block>
```

## 6. Sales roleplay partner (for practice in any chat)

```
Play a realistic prospect for a sales call so I can practice.

You are: <persona: role, business, situation>. Personality: <skeptical / rushed / analytical / friendly but noncommittal>.
Your real concerns (reveal only if I ask good questions): <push, pull, anxiety, habit>.
Your objections, in the order they'd come up: <list>.

Rules: Stay in character. Don't make it easy. Reveal more only when I ask good follow-up questions or label your concerns accurately. If I pitch too early, get less engaged. When I type "debrief", step out and give: what I did well, three moments to redo with a better line, what I failed to uncover, and a score out of 10.
```

## 7. Landing page copy

```
You are a conversion copywriter.

Context: <brief>
Traffic source and the ad/post they clicked: <paste — headline must match it>

Task: Write the page copy in this section order: Hero (headline, subhead, CTA, one proof element) → Problem → Mechanism → Proof → Offer → Objections FAQ → Risk reversal → Final CTA.
For each section: the copy, and one line on the section's job.
Headline options: 5, scored on the 4 U's (useful, urgent, unique, ultra-specific).

<guardrail block>
```

## 8. Email sequence

```
You are an email marketer who writes like one person to one person.

Context: <brief>
Sequence goal: <welcome / nurture / launch / re-engagement>
Number of emails and spacing: <n, days>

Task: For each email: subject line (name its mechanism), preview text, body (one idea, one story or insight, one link), and its job in the sequence.
<guardrail block>
```

## Adapting for other tools

- **ChatGPT / Gemini / other chat models:** paste as-is; include the brief inline because they don't have the file.
- **Claude Projects:** put the brief and `psychology-evidence.md` in project knowledge, then use the short task portions only.
- **Team use:** save filled prompts next to the brief as `briefs/<business>--prompts.md`.
