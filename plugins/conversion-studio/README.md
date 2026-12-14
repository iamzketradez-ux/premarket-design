# Conversion Studio

Three connected engines for business work, driven by one buyer brief and one evidence-graded psychology core.

| Skill | Makes | Modes |
|---|---|---|
| **prompt-architect** | Turns a spoken or typed idea into a precise, expert-vocabulary prompt for any tool — or one idea into matching script + visual prompts | Script · Visual · Unified · General |
| **script-architect** | Hooks, short-form scripts, ads, VSLs, sales-call guides, objection handling, DMs, emails, landing-page copy | Write · Research · Review · Roleplay · Prompt pack · Learn from video · Test plan |
| **visual-architect** | Landing pages, pricing and checkout, ad creatives, thumbnails, brand/design systems, tokens | Direction · Build · Critique · Prompt pack |

**How they connect:** both read the same `briefs/<business>.md` (offer, buyer, awareness level, objections, real proof, voice). Script Architect ends every visual asset with a *visual handoff*; Visual Architect designs from it. Same message, same buyer, words and visuals pulling one way.

**What keeps it honest:** every psychology principle carries an evidence grade (A replicated → X myth), popular myths are flagged, and nothing invents proof, numbers, testimonials or studies — gaps become `[NEED: …]`.

## Install

**Claude Code** (CLI, desktop, web):
```
/plugin marketplace add iamzketradez-ux/premarket-design
/plugin install conversion-studio@zke-studio
```

**claude.ai / Claude apps:** run `scripts/package.sh`, then upload `dist/prompt-architect.zip`, `dist/script-architect.zip` and `dist/visual-architect.zip` in Settings → Capabilities → Skills (one at a time).

## A dedicated Prompt Studio chat

Create a Claude Project, paste [`project/prompt-studio-instructions.md`](project/prompt-studio-instructions.md) into its instructions, and enable the three skills. Every chat in that project then takes your spoken ideas and returns finished prompts.

## Use

Just ask; the skills trigger on the task (or use `/conversion-studio:prompt-architect`, `/conversion-studio:script-architect`, `/conversion-studio:visual-architect` in Claude Code):
- "Turn this into a prompt: <voice note>."
- "Write 3 hooks and a 40-second reel script for <offer>."
- "Build a discovery call guide and objection handlers for <offer>."
- "Roleplay a skeptical prospect for <offer>, then debrief me."
- "Mine these reviews for voice of customer and update the brief." (paste reviews)
- "Design the landing page for this script — dark-luxury — and build it."
- "Critique this page" (screenshot or URL).
- "Transcribe this YouTube video and pull out the techniques I can use: <link>."
- "Give me Midjourney prompts for a campaign moodboard in this brand."

First time for a business, it asks at most five questions and offers to save the brief. Ask for "clean" output to drop the why-it-works annotations.

## Structure

```
shared/                 source of truth for the psychology core, ethics rules and brief template
skills/*/SKILL.md       workflow for each engine
skills/*/references/    loaded on demand (shared files are copied in by scripts/sync-shared.sh)
scripts/package.sh      syncs shared files and builds upload zips into dist/
```

Edit files in `shared/`, never the copies under `skills/*/references/`, then run `scripts/sync-shared.sh`.
