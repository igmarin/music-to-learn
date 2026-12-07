# Decisions

- 2026-12-06 — User: the tool **complements** Rocksmith, Yousician, TrueFire; it does not replace or compete with them.
- 2026-12-06 — User: v1 is for the user only, open source; **no copyrighted songs, tabs or CDLC in the repo**.
- 2026-12-06 — Verdict Narrow (agent, accepted by user): start with song analysis for **surf**, using existing tab files; audio transcription (`prep_cdlc.sh` path) deferred. Reason: 10–15 h/week, transcription quality is the most likely failure, goal is understanding not transcription.
- 2026-12-06 — User: gamification only after MVP is validated; progress tracking and a structured path are in v1; genres expand later.
- 2026-12-06 — User: use chief-of-staff mode; wiki lives in `docs/wiki/`.
- 2026-12-06 — User: copyleft licenses (GPL/AGPL) are acceptable; the tool is for personal use first, not a consumer product, so license is not a selection criterion.

See [Pre-plan](preplan-2026-12-06.md).
- 2026-12-07 — User: **drums are not a requirement**. Priority instruments: guitar and bass first; vocal melody/singing ranks above drums. Supersedes the 2026-12-06 rejection criterion wording "every instrument's part (incl. drums)".
- 2026-12-07 — User: before paying for Songsterr Plus, review Ultimate Guitar and other song sources.
- 2026-12-07 — User: song source for v1 = free user-uploaded Guitar Pro files (UG/GProTab), downloaded by hand; no Songsterr subscription yet. Checked at `9bc331af`: `songs/dale-dick-misirlou.gp3` (lead, rhythm, bass, trumpet, drums) and `songs/the-shadows-apache.gp3` (3 rhythm guitars, lead, bass, drums) both parse with PyGuitarPro and open in TuxGuitar; neither file has section markers.
