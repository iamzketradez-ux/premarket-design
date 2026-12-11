# Learn From a Video — Turn a YouTube Lesson Into Usable Technique

Use when the user sends a YouTube link (or a transcript) about scriptwriting, speaking, sales, hooks or persuasion and wants it transcribed, studied or turned into skills.

## 1. Get the content

Pick the cheapest route that answers the question, and say the cost before spending credits.

| Route | Gives | Cost | Use when |
|---|---|---|---|
| User pastes the transcript (YouTube → "…more" → "Show transcript", then copy) | Spoken words | Free | Always offer this first if credits matter |
| vidIQ `vidiq_video_transcript` with the link | Spoken words with timing | 5 vidIQ credits per video | Default for a link, when the vidIQ connector is available |
| vidIQ `vidiq_video_watch` with the link (long-form) or `vidiq_watch_shortform_content` (Shorts/Reels/TikTok) | What happens on screen: delivery, gestures, cuts, on-screen text | 25 credits per YouTube video | The lesson is about *delivery* or editing, not only words |

- If no transcript exists (no captions, private, live), report the reason the tool gives. Don't guess the content from the title.
- Don't download videos through other routes, and don't present a summary as if it were the transcript.
- For several videos, give the total credit cost and get a yes before starting.

## 2. Deliver what was asked

- **"Transcribe it":** clean transcript — remove filler ("um", repeated words) only if asked; keep timestamps every ~30–60 s; mark unclear audio `[inaudible]`. Save to `library/transcripts/<channel>--<video-slug>.md` with the link, title, channel and date retrieved at the top.
- **"Study it" / "what can I learn":** do step 3.

## 3. Extract technique, not summary

For each technique the speaker teaches or demonstrates:

| Field | Content |
|---|---|
| Technique | Name it in plain words |
| Quote / timestamp | Verbatim line where it's taught or shown |
| Mechanism | Why it would work — map to `psychology-evidence.md` where possible |
| Evidence grade | A–X per `psychology-evidence.md`. A speaker's confidence is not evidence; most YouTube advice is C. Flag myths. |
| How to apply | One concrete example rewritten for the user's business from their brief |
| Drill | A 5-minute exercise to practice it |

Then:
- **Demonstrated vs. claimed:** does the video itself use the technique (its own hook, structure, delivery)? What it does is often more useful than what it says.
- **Conflicts:** where the advice contradicts the references or the user's own data, say so and say which to trust.
- **Top 3 to use this week,** ranked by expected impact for the user's current business.

## 4. Build the library

Append the extracted techniques to `library/techniques.md` (create it if missing), grouped by: hooks · structure · delivery · conversation/sales · editing. One entry per technique with source link and grade. Merge duplicates and note when several sources agree.

When writing scripts later, check `library/techniques.md` alongside the references, and say when a choice comes from the user's library.
