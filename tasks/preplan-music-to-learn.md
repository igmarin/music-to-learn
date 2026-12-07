## Pre-Plan: music-to-learn — learn music theory through songs you love (guitar + bass)

_Interview date: 2026-12-06_

### Verdict
**Narrow** to: understanding one song at a time (chord progression, song structure, what each instrument does per section, read as sheet music), for surf songs that already have a multi-track tab file; audio-to-CDLC transcription deferred. Reason, from the user's answers: 10–15 h/week solo, poor transcription quality is the named most likely failure, and the goal is understanding songs, not producing Rocksmith files.

### Brief
- **Problem:** Rocksmith, Yousician and TrueFire teach the user to *play* songs, not to understand *why* they work. Yousician feels superficial (topic A, then next topic); TrueFire is single-topic and its full catalog costs ~100 USD/month; YouTube and books lack engagement. The user wants a complement to these, not a replacement.
- **User:** the user only (v1). Basic on guitar, a bit past basic on bass. Mac, Rocksmith 2014 via Steam, TuxGuitar works fine. Gets songs from CustomsForge CDLC.
- **Hard constraints:** 10–15 h/week, no deadline, passion project, open source, macOS. No copyrighted songs, tabs or CDLC stored in the repo.
- **Narrowed scope (v1):** song analysis (progression, structure, per-instrument roles per section, notation), one genre (surf), progress tracking, a structured learning path.
- **Non-goals (v1):** gamification (after MVP is validated), scoring playing (Rocksmith does it), a course catalog, audio transcription to MIDI/CDLC, genres beyond surf (later), other users.
- **Success measure:** for songs the user loves, explain the chord progression and form, say what each instrument does per section ("guitars play this progression while bass and drums do something else"), and read the guitar/bass part from notation. Worth: deeper understanding that current paid tools don't give; a complement to them, not a money saving.
- **Most likely failure:** analysis/transcription quality too poor to trust, from losing track of what quality means and how to measure it. Cost: unknown; user accepts it as the problem to overcome.
- **Most costly failure:** not identified; user is not worried (new and exciting to them). Cost: unknown, accepted.

### Open Risks and Unknowns
- Does a tool already do per-instrument, per-section song analysis with notation (recalled, not checked: Hooktheory TheoryTab, Soundslice, Songsterr, Guitar Pro, Moises)?
- Which song source gives every instrument's part (incl. drums) without transcribing audio: CDLC (recalled: guitar/bass only) or multi-track tab files TuxGuitar opens? If none does, transcription is on the critical path and the most likely failure hits the core goal.
- Legal limits once others use it: what an open-source learning tool may parse, derive or share from copyrighted songs, tabs and CDLC.
- How to measure analysis quality (no metric defined yet).
- `prep_cdlc.sh` is an untested proof of concept (no tests, no usage docs).
- Costs of both failures are unknown.

### Document Rejection Criteria
- [ ] Compares at least 3 existing tools on: per-instrument song analysis, sheet-music support, Mac support, and monthly cost.
- [ ] States which source gives every instrument's part for a surf song without transcribing audio, or states that none does.

### Handoff
Paste into a fresh session (deep research):

> Research for a personal, open-source, macOS learning tool. Verdict: Narrow. Scope in effect: help one learner (basic guitar, above-basic bass; uses Rocksmith 2014 on Steam, TuxGuitar, Yousician, TrueFire) understand songs they love — chord progression, song structure, what each instrument (guitars, bass, drums) does in each section, and reading parts as sheet music — starting with surf music, using songs that already have tab files; audio transcription is deferred. 10–15 h/week, no deadline, no copyrighted material in the repo.
>
> Investigate:
> 1. Which existing tools already do per-instrument, per-section song analysis with notation (start with Hooktheory TheoryTab, Soundslice, Songsterr, Guitar Pro, Moises, Rocksmith+, Chordify; add others)? For each: analysis depth, sheet-music support, Mac support, monthly cost, import/export formats.
> 2. Which song sources contain every instrument's part (including drums) for a surf song without transcribing audio: Rocksmith CDLC (PSARC/XML), Guitar Pro / TuxGuitar files, MusicXML, MIDI? What each format holds and what libraries read it.
> 3. Legal limits for an open-source tool that parses user-supplied copyrighted tabs/CDLC and derives analysis, vs. distributing them.
> 4. How others measure the quality of automatic chord/structure analysis or transcription.
> 5. What is missing in the market that this tool would uniquely fill — or whether an existing tool already covers the goal.
>
> Reject the result unless it compares at least 3 tools on per-instrument analysis, sheet-music support, Mac support and monthly cost, and states which source gives every instrument's part for a surf song without audio transcription (or that none does).
