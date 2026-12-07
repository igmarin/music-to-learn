# Open-source research: song analysis, notation, progress tracking (guitar + bass, macOS)

_Checked 2026-12-06 with `gh api` / `gh search repos`. "Last commit" = date of the newest commit on the default branch (not `pushed_at`). Stars as of that day. "Stale" = no commit since before 2024-12-06. Commercial apps are out of scope (covered separately)._

Scope notes:
- GitHub searched. GitLab search for "tablature" returned nothing relevant. Codeberg API search failed (non-JSON response): **Codeberg not covered**.
- macOS column: "yes" only where a Mac build, Mac install instructions, or a platform-independent runtime (Python/JS/JVM) was seen; otherwise "not verified".
- Where GitHub reports no license or `NOASSERTION`, the license below comes from the repo's LICENSE file or README, as noted.

## 1. Song-file readers / parsers

| Repo | Purpose | Lang | License | Stars | Last commit | macOS | Fit |
|---|---|---|---|---|---|---|---|
| [CoderLine/alphaTab](https://github.com/CoderLine/alphaTab) | Parse + render + play GP3-5, GPX (GP6), GP7-8 (.gp), MusicXML, Capella, alphaTex | TypeScript (also .NET/Kotlin builds) | MPL-2.0 (LICENSE file; GitHub shows NOASSERTION) | 1966 | 2026-12-06 | yes (browser/JS) | **Dependency.** All tracks incl. drums: percussion model + drum-tab test files (`percussion-all.gp5`, `drum-tabs.gp`) in repo. No MIDI-file importer found in tree. Exporters: GP7 and alphaTex only (no MusicXML export). |
| [Perlence/PyGuitarPro](https://github.com/Perlence/PyGuitarPro) | Read/write GP3, GP4, GP5 in Python | Python | LGPL-3.0 | 375 | 2026-11-10 | yes (pure Python) | **Dependency** for Python analysis. GP3-5 only (no GPX/GP7). Exposes percussion tracks (README: "map percussion notes"). Used by feedBack. |
| [slundi/guitarpro](https://github.com/slundi/guitarpro) | Read/write GP3-5, GPX, GP7+, MuseScore .mscz, MusicXML | Rust | MIT | 56 | 2026-12-06 | not verified (Rust, should build) | Dependency candidate if Rust; README marks GP6/7 as "initial support". Small project. |
| [helge17/tuxguitar](https://github.com/helge17/tuxguitar) | Maintained TuxGuitar tab editor (reads GP3-5/GPX, MusicXML/MIDI import) | Java | LGPL (README; version not verified; GitHub shows none) | 1679 | 2026-12-03 | yes (user already runs it) | **Reference / converter.** Already in the user's workflow; can export MusicXML/MIDI for other tools (export list from memory, not verified). |
| [cuthbertLab/music21](https://github.com/cuthbertLab/music21) | Parses MusicXML, MIDI, ABC, Humdrum, MEI; also analysis (see §2) | Python | BSD-3-Clause | 2643 | 2026-11-18 | yes | **Dependency** for MusicXML/MIDI. Does not read Guitar Pro. |
| [mido/mido](https://github.com/mido/mido) | Low-level MIDI file/message I/O | Python | MIT | 1663 | 2026-11-09 | yes | Dependency only if raw MIDI is needed; drums = channel 10. |
| [mikeoliphant/PsarcUtil](https://github.com/mikeoliphant/PsarcUtil) | Read Rocksmith PSARC files | C# | MIT | 7 | 2026-09-14 | not verified | Reference for CDLC path. |
| [sandiz/psarcjs](https://github.com/sandiz/psarcjs) | Read/write PSARC from Node | TypeScript | MIT | 14 | 2020-02-03 | not verified | **Stale.** Reference only. |
| [iminashi/Rocksmith2014.NET](https://github.com/iminashi/Rocksmith2014.NET) | Libraries for PSARC, SNG, RS XML, EOF + DLC Builder | F#/C# | MIT | 119 | 2026-10-12 | yes (macOS publish workflow in README) | Best-maintained CDLC reader; see §5. |

Drums: Guitar Pro files can carry a drum track (confirmed by alphaTab and PyGuitarPro test data / docs; whether a given surf tab includes one depends on the file). Rocksmith 2014 CDLC arrangements are lead/rhythm/bass/vocals; **no drums in CDLC** (recalled, not verified here). feedBack converts drums from GP files (`tests/test_gp2rs_drums.py`), not from CDLC.

## 2. Music theory / analysis libraries

| Repo | Purpose | Lang | License | Stars | Last commit | macOS | Fit |
|---|---|---|---|---|---|---|---|
| [cuthbertLab/music21](https://github.com/cuthbertLab/music21) | Chord naming (`chordify`), key detection (Krumhansl etc.), Roman numerals from chords, Roman-numeral text format | Python | BSD-3-Clause | 2643 | 2026-11-18 | yes | **Dependency (core analysis).** Mature; works on symbolic data. Feature list from music21 docs/memory, not re-verified today. |
| [tonaljs/tonal](https://github.com/tonaljs/tonal) | Theory primitives: notes, intervals, chord detect from notes, keys, scales, Roman numerals | TypeScript | MIT (package.json; GitHub shows none) | 4294 | 2026-12-04 | yes (JS) | Dependency if the app is JS; no score parsing, no key detection over a piece. |
| [CPJKU/partitura](https://github.com/CPJKU/partitura) | Load MusicXML/MIDI/MEI; key estimation, voice separation | Python | Apache-2.0 | 386 | 2026-05-25 | yes | Alternative/complement to music21. |
| [MarkGotham/When-in-Rome](https://github.com/MarkGotham/When-in-Rome) | Corpus of Roman-numeral analyses + code | Python | CC BY-SA 4.0 (README badge) | 98 | 2026-05-27 | yes | **Reference / evaluation data** for measuring analysis quality (classical/pop corpora, not surf). |
| [napulen/AugmentedNet](https://github.com/napulen/AugmentedNet) | Neural Roman-numeral analysis from scores | Python (notebooks) | MIT | 53 | 2023-11-28 | not verified | **Stale.** Reference only. |
| [urinieto/msaf](https://github.com/urinieto/msaf) | Music structure (section) segmentation | Python | MIT | 561 | 2026-12-02 | yes | **Audio only**, not symbolic. Reference for the deferred audio path. |

Gap: no maintained open-source library found that segments form (verse/chorus) from symbolic tab data. Practical source to check: section markers already in GP files (alphaTab exposes "section" markers on master bars, from memory, not verified; not checked against real surf tabs).

## 3. Notation + tab rendering

| Repo | Purpose | Lang | License | Stars | Last commit | macOS | Fit |
|---|---|---|---|---|---|---|---|
| [CoderLine/alphaTab](https://github.com/CoderLine/alphaTab) | Standard notation + tab + drum notation, built-in player/cursor | TypeScript | MPL-2.0 | 1966 | 2026-12-06 | yes | **Dependency.** Only renderer here that reads GP files directly. Used by its-mytabs and feedBack's staffview plugin. |
| [opensheetmusicdisplay/opensheetmusicdisplay](https://github.com/opensheetmusicdisplay/opensheetmusicdisplay) | Render MusicXML in browser (on VexFlow) | TypeScript | BSD-3-Clause | 2043 | 2026-12-02 | yes | Dependency if the pipeline is MusicXML-first. |
| [rism-digital/verovio](https://github.com/rism-digital/verovio) | Engraving for MEI/MusicXML/Humdrum (C++/WASM/Python) | C++ | LGPL-3.0 | 996 | 2026-12-03 | yes | Dependency for high-quality static engraving; tab support thinner than alphaTab (not verified in detail). |
| [vexflow/vexflow](https://github.com/vexflow/vexflow) | Low-level notation + tab drawing API (current home) | TypeScript | MIT | 279 | 2026-12-03 | yes | Low-level; more work than alphaTab. Old home [0xfe/vexflow](https://github.com/0xfe/vexflow) (4407 stars, last commit 2025-03-05) moved here. |
| [paulrosen/abcjs](https://github.com/paulrosen/abcjs) | Render ABC notation | JS | MIT (LICENSE.md; GitHub shows NOASSERTION) | 2382 | 2026-11-18 | yes | Reference only; ABC is not the user's source format. |

## 4. Existing open-source apps close to the goal

| Repo | Purpose | Lang | License | Stars | Last commit | macOS | Fit |
|---|---|---|---|---|---|---|---|
| [got-feedBack/feedBack](https://github.com/got-feedBack/feedBack) (+ [feedBack-desktop](https://github.com/got-feedBack/feedBack-desktop)) | Open-source Rocksmith-style player ("Slopsmith", renamed): GP → playable full-band charts (guitar, bass, keys, **drums**), note highway, staff view, A-B loops, section practice, per-instrument progression paths + quests, plugins | Python + JS; desktop C++/Electron | AGPL-3.0 (core and desktop) | 212 / 129 | 2026-07-23 / 2026-07-22 | yes: desktop release has `feedback-macos-arm64.zip` and `osx-arm64` .pkg (release v0.3.0 nightly, 2026-07-23) | **Reference (or fork if AGPL is fine).** Closest match; see below. |
| [louislam/its-mytabs](https://github.com/louislam/its-mytabs) | Self-hosted web tab viewer/player (Songsterr-like) for .gp/.gpx/.gp3-5/MusicXML/.capx, built on alphaTab | TypeScript | MIT | 609 | 2026-11-11 | yes (Deno install listed for macOS) | **Fork or reference** for a permissive alphaTab-based viewer. No theory analysis. |
| [helge17/tuxguitar](https://github.com/helge17/tuxguitar) | Tab editor/player | Java | LGPL | 1679 | 2026-12-03 | yes | Reference; already used by the user. |
| [musescore/MuseScore](https://github.com/musescore/MuseScore) | Notation editor (MusicXML, MIDI, GP import) | C++ | GPL-3.0 (LICENSE.txt) | 15551 | 2026-12-06 | yes | Reference / manual converter tool; do not embed. |
| [agourlay/ruxguitar](https://github.com/agourlay/ruxguitar) | Guitar Pro tab player | Rust | Apache-2.0 | 224 | 2026-11-27 | not verified | Reference. |
| [SeeLook/nootka](https://github.com/SeeLook/nootka) | Score-reading + ear trainer for guitar/bass | C++ | GPL-3.0 | 47 | 2025-08-18 | not verified | Reference for reading-practice exercises. |
| [lenmus/lenmus](https://github.com/lenmus/lenmus) | Structured theory + ear-training course | C++ | GPL-3.0 | 85 | 2025-09-15 | not verified | Reference for curriculum structure. |
| [birdears/birdears](https://github.com/birdears/birdears) | Functional ear training (CLI) | Python | AGPL-3.0 | 80 | 2026-02-16 | not verified | Reference only. |

Seen and not recommended: `sandiz/rs-manager` (Rocksmith stats manager, GPL-3.0, last commit 2021-09-06, **stale**); `askitcommv-bit/rustguitar` (Rust TuxGuitar rewrite, LGPL-2.1, created 2026-12-02, 25 commits: too new to judge); `pkircher29/ChordScout` (audio chord recognition, no license, 0 stars). Several `slopsmith-desktop` copies under other accounts (e.g. JayMan8-1, xpoppyxseedx, DullPilot) are unofficial mirrors; use `got-feedBack` only. A repo named like a commercial amp-sim product turned up in a "guitarpro" search and looks like a pirated-software lure; ignore it.

## 5. Rocksmith CDLC creation tooling (deferred path)

| Repo | Purpose | Lang | License | Stars | Last commit | macOS | Fit |
|---|---|---|---|---|---|---|---|
| [iminashi/Rocksmith2014.NET](https://github.com/iminashi/Rocksmith2014.NET) | DLC Builder (`samples/DLCBuilder`) + PSARC/SNG/XML libs | F# | MIT | 119 | 2026-10-12 | yes (macOS publish workflow) | **Use** if CDLC creation returns to scope. |
| [raynebc/editor-on-fire](https://github.com/raynebc/editor-on-fire) | EOF chart editor; exports Rocksmith XML | C | BSD-style (license.txt; GitHub shows NOASSERTION) | 132 | 2026-12-06 | not verified | Use as a tool, not a library. |
| [rscustom/rocksmith-custom-song-toolkit](https://github.com/rscustom/rocksmith-custom-song-toolkit) | Classic Rocksmith Custom Song Toolkit | C# | no license file found | 373 | 2024-05-31 | not verified | **Stale-ish** (18 months); no license = reference only. |
| [mikeoliphant/ChartConverter](https://github.com/mikeoliphant/ChartConverter) | PSARC / Rock Band → OpenSongChart format | C# | GPL-3.0 | 29 | 2026-12-02 | not verified | Reference. |

## Closest existing project

**got-feedBack/feedBack (formerly Slopsmith).** The rename is supported by its sectionmap plugin README, which links "Slopsmith" to `got-feedback/feedback`. Checked in its tree on 2026-12-06:
- Converts GP3/4/5 and GPX to its own chart format using PyGuitarPro (`lib/gp2rs.py`, `lib/gp2rs_gpx.py`), including drum parts (`tests/test_gp2rs_drums.py`) and standard notation (`lib/gp2notation.py`).
- Plugins: section map (MIT), staff view on alphaTab (AGPL), a guitar-theory fretboard lab (no license file).
- Per-instrument progression paths (`data/progression/paths/{guitar,bass,drums,keys}.json`).

What it does **not** do (file-name search over `lib/`, `static/`, `tests/` for roman/harmon/key/theory/chord found nothing beyond chord rendering on the highway):
- No harmonic analysis: no key detection, no Roman numerals, no progression explanation.
- No per-section "what each instrument does" summary.

Its progression paths reward playing: e.g. bass level 1 is "finish a song", "80%+ accuracy" and "daily quests". That is gamified play, not a theory curriculum. Core does not read encrypted PSARC; its README says user-supplied open formats only.

So the closest project covers loading and playback. The theory-understanding layer the pre-plan targets is still missing.

## Suggested building blocks (max 5)

1. **alphaTab**: the only maintained option that both parses every GP version (3 to 8) including drum tracks, and renders tab + notation with playback. MPL-2.0 is file-level copyleft and safe to use from an app.
2. **music21**: the strongest open-source symbolic analysis (chords, key, Roman numerals); BSD. It cannot read GP. alphaTab cannot export MusicXML. A bridge is needed: PyGuitarPro for GP3-5, or TuxGuitar/MuseScore export to MusicXML (manual, not verified for all GP versions).
3. **PyGuitarPro**: Python access to GP3-5 tracks, incl. percussion, for feeding music21. LGPL-3.0 as an unmodified library is fine. No GP6/7/8.
4. **its-mytabs**: MIT, small, alphaTab-based viewer to fork or study for the UI, rather than starting from feedBack's AGPL code.
5. **When-in-Rome**: ground-truth Roman-numeral analyses to measure analysis quality (the pre-plan's named failure). Use it as an evaluation set, not bundled data, because of CC BY-SA.

## License risks

- **feedBack / feedBack-desktop: AGPL-3.0.** Forking or copying code makes the tool AGPL. Acceptable for an open-source tool, but it binds every future use, including network use. Plugin licenses are mixed: sectionmap MIT, staffview AGPL, guitar-theory none.
- **GPL-3.0:** MuseScore, ChartConverter, nootka, lenmus, rs-manager. Copying code forces GPL; running them as separate tools does not.
- **AGPL-3.0:** birdears.
- **LGPL:** PyGuitarPro (3.0), Verovio (3.0), TuxGuitar (version not verified). Fine as unmodified dependencies; modifications to the library must be shared.
- **MPL-2.0:** alphaTab. Changes to alphaTab's own files must stay MPL; your code can use any license.
- **CC BY-SA 4.0:** When-in-Rome data. Share-alike applies if redistributed.
- **No license** (all rights reserved by default): rocksmith-custom-song-toolkit, ChordNova, guitar-theory-lab (and its feedBack port). Reference only; do not copy code.
- Copyright in songs, tabs and CDLC is separate from code licenses and is not covered here (see pre-plan open risk).
