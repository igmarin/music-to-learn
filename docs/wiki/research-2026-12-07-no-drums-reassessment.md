# Re-assessment after dropping drums, 2026-12-07

On 2026-12-07 the user dropped drums as a requirement. Guitar and bass now come first, and the vocal melody (pitch plus lyrics) ranks above drums ([decisions](decisions.md)). This note re-checks the conclusions of the [existing-tools report](research-2026-12-06-existing-tools.md) and the [open-source report](research-2026-12-06-open-source.md). It does not survey song sources; another agent is doing that.

All claims were checked on 2026-12-07 against the cited file or page, unless marked "not verified". Repo files were read from the default branch with `gh api` and `raw.githubusercontent.com`. This is a summary of sources, not legal advice.

**Bottom line:**

- CDLC is back in play as a source for guitar, bass and lyrics. Its vocals are lyrics with syllable timing only, with no usable pitch.
- A downloaded CDLC can only be read by decrypting it, so the 2026-12-06 advice to "read only unencrypted XML" does not work for downloaded files.
- The best format for guitar, bass and a singable melody is still **Guitar Pro or MusicXML with a pitched vocal track that has lyrics**. alphaTab renders it.
- The four surf test songs are instrumentals, so vocal support does not matter for v1.

## What changed

### Conclusions that depended on drums

| 2026-12-06 conclusion | Did it depend on drums? | Status on 2026-12-07 |
|---|---|---|
| "The practical source with every part, drums included, is a multi-track Songsterr transcription" (existing-tools summary) | Yes. Drums were Songsterr's edge over CDLC. | **Weakened.** Songsterr's remaining edge over CDLC is standard notation in Guitar Pro form, with no decryption needed. Whether its downloads include all tracks is still not verified. Comparing sources is the other agent's task. |
| "Rocksmith CDLC cannot supply drums" means CDLC is ruled out as a full source (existing-tools §2, Gap) | Yes, that was the only disqualifier stated. | **CDLC qualifies again** for guitar and bass. See the CDLC section below. |
| Rejection criterion 2: "every instrument's part for a surf song (incl. drums)" | Yes | Should now read "guitar and bass parts (and vocal melody where the song has one)". Superseded by the 2026-12-07 decision. The pre-plan file was not edited. |
| alphaTab is the top building block, as "the only maintained option that parses every GP version including drum tracks" (open-source, building block 1) | Partly. Drums were part of the stated reason. | **Still first**, for different reasons: it reads GP3–GP8 and MusicXML, and its test data covers lyrics (below). |
| PyGuitarPro "incl. percussion"; mido "drums = channel 10"; feedBack "including drum parts" | Drums were a listed plus | Drums no longer count. These rankings rest on their other features. |
| "Not researched: Rock Band and Clone Hero charts, which include drum parts" | Yes | They matter now for a different reason: Rock Band-style MIDI carries **pitched vocals**. See "Vocal melody support". |
| "Guitars play this progression while bass **and drums** do something else" (pre-plan success measure) | Wording only | Drop "and drums". Nothing else changes. |

These conclusions did **not** depend on drums and still hold:

- No tool combines section labels, per-instrument parts and Roman-numeral harmony.
- The legal split: parsing your own files is low risk, distributing songs is not.
- The mir_eval quality metrics.
- The "don't rebuild a notation renderer" objection.

### The four surf test songs have no vocal track

The track lists cited on 2026-12-06 show no vocal track for any of the test songs ([Misirlou](https://www.songsterr.com/api/songs?pattern=misirlou), [Pipeline](https://www.songsterr.com/api/songs?pattern=pipeline), [Wipe Out](https://www.songsterr.com/api/songs?pattern=wipe%20out%20surfaris), [Walk Don't Run](https://www.songsterr.com/api/songs?pattern=walk%20don%27t%20run)):

- Misirlou: lead, rhythm, bass, piano, trumpet, drums.
- Pipeline: two guitars, muted guitar, acoustic bass, drums.
- Wipe Out: lead, bass, drums.
- Walk Don't Run: lead, rhythm, bass, drums.

So for v1 surf, **the lead guitar is the melody**. The vocal priority only matters for vocal surf songs or later genres. This is drawn from the 2026-12-06 citations, not a new survey.

### Rocksmith CDLC: back in play, but only by decryption

**Arrangements.** A CDLC can hold Lead, Combo, Rhythm and Bass arrangements, plus Vocals and Showlights ([Arrangement.fs](https://github.com/iminashi/Rocksmith2014.NET/blob/main/src/Rocksmith2014.DLCProject/Arrangement.fs), checked 2026-12-07). The instrumental XML holds sections, chord templates with chord names, beats, and string/fret notes. That was verified on 2026-12-06. Without the drum requirement, CDLC covers both priority instruments.

**Vocals are lyrics plus timing, not a singable melody:**

- The XML `Vocal` type has `time`, `note`, `length` and `lyric`. The library documents `note` as "The MIDI note of the vocal. **Not used in Rocksmith 2014**" ([Vocal.cs](https://github.com/iminashi/Rocksmith2014.NET/blob/main/src/Rocksmith2014.XML/Vocal.cs)).
- Both EOF-made samples in the repo set `note="254"` on every syllable, which is a placeholder and not a pitch ([Vocals.xml](https://github.com/iminashi/Rocksmith2014.NET/blob/main/tests/Rocksmith2014.XML.Tests/Vocals.xml), [vocals_RS2_EXT.xml](https://github.com/iminashi/Rocksmith2014.NET/blob/main/tests/Rocksmith2014.DLCProject.Tests/vocals_RS2_EXT.xml)).
- The packed SNG form keeps an `int32 Note` field ([SNG Vocal.fs](https://github.com/iminashi/Rocksmith2014.NET/blob/main/src/Rocksmith2014.SNG/Types/Vocal.fs)). Whether any real CDLC stores a true pitch there is **not verified**.
- Lyrics are syllables. A `-` suffix joins a syllable to the next one, a `+` suffix ends a line, and each lyric is limited to 47 bytes ([VocalsChecker.fs](https://github.com/iminashi/Rocksmith2014.NET/blob/main/src/Rocksmith2014.XML.Processing/Checkers/VocalsChecker.fs)).
- So treat CDLC vocals as timed lyrics only.

**Arrangement XML is not shipped inside the PSARC (corrects 2026-12-06):**

- DLC Builder's `PackageBuilder.fs` packs arrangements as `songs/bin/<platform>/*.sng`. The only XML it packs is `songs/arr/*_showlights.xml`. It calls `PSARC.Create(path, true, …)`, and that `true` turns on TOC encryption ([PackageBuilder.fs](https://github.com/iminashi/Rocksmith2014.NET/blob/main/src/Rocksmith2014.DLCProject/PackageBuilder.fs), [PSARC.fs](https://github.com/iminashi/Rocksmith2014.NET/blob/main/src/Rocksmith2014.PSARC/PSARC.fs)).
- The PSARC table of contents is AES-CFB encrypted with a fixed key that is hard-coded in the MIT repo ([PSARC Cryptography.fs](https://github.com/iminashi/Rocksmith2014.NET/blob/main/src/Rocksmith2014.PSARC/Cryptography.fs)). SNG files are AES-CTR encrypted with separate PC and Mac keys ([SNG Cryptography.fs](https://github.com/iminashi/Rocksmith2014.NET/blob/main/src/Rocksmith2014.SNG/Cryptography.fs)).
- The library's `PsarcImporter` rebuilds `arr_*_RS2.xml`, including vocals, from the decrypted SNG ([PsarcImporter.fs](https://github.com/iminashi/Rocksmith2014.NET/blob/main/src/Rocksmith2014.DLCProject/PsarcImport/PsarcImporter.fs)).
- Whether CDLC built with the older Custom Song Toolkit also packs plain arrangement XML is **not verified**.
- **What this means:** the 2026-12-06 advice "read only unencrypted XML to stay clear of DMCA § 1201" does not work for a CDLC downloaded from CustomsForge. Every reader decrypts: Rocksmith2014.NET, RocksmithToTab and 0x0L/rocksmith. Plain XML exists only in an author's EOF or DLC Builder project, or in a folder someone has already unpacked.

**Existing tools that read CDLC:**

- Rocksmith2014.NET (MIT, last commit 2026-10-12) decrypts and converts SNG to XML.
- feedBack's `lib/loosefolder.py` plays a folder of raw RS2014 XML files (`lead.xml`, `bass.xml`, plus `audio.wem`). It detects a vocals XML as lyrics through `_has_lyrics` ([loosefolder.py](https://github.com/got-feedBack/feedBack/blob/main/lib/loosefolder.py)). It does not decrypt; someone else must unpack the files first.
- RocksmithToTab converts arrangements to Guitar Pro. That was cited 2026-12-06 and not re-checked. Whether it converts vocals is **not verified**.

**Legal caveat, unchanged and still open:**

- The 2026-12-06 report flagged DMCA § 1201, which bars circumventing access controls, and said the § 1201(f) interoperability exemption is narrow and unconfirmed here ([17 U.S.C. § 1201](https://www.law.cornell.edu/uscode/text/17/1201)). Its checklist said "do not decrypt **official** content".
- No source found covers decrypting **fan-made** CDLC that fan tools pack with the game's key. That question is **not verified** either way.
- A public MIT repo shipping the keys is not legal clearance.
- CustomsForge's agreement bans CDLC of officially released songs and any monetizing ([CDLC Agreement](https://ignition4.customsforge.com/kb/article/Rules%20and%20Guidelines/cdlc-agreement), cited 2026-12-06).
- **Practical reading:** CDLC is usable as a personal, local input. Decryption would come from an existing external tool the user runs, not from code in this repo. Shipping a decryptor in the open-source repo carries the open § 1201 question.

**Notation:** CDLC is a string/fret note-highway format with no standard notation. Showing it as sheet music needs a conversion to Guitar Pro or MusicXML: RocksmithToTab (not re-checked), or EOF export (**not verified**).

## Vocal melody support

A singable line needs **pitch, rhythm and lyrics tied to notes**, next to the guitar and bass tracks.

| Format | Pitch + lyrics with guitar/bass? | Detail (checked 2026-12-07) |
|---|---|---|
| **Guitar Pro** (.gp3–5, .gpx, .gp) | **Yes**, if the file has a vocal track. The melody is an ordinary pitched track, and lyrics attach to that track's beats. | GP3–5 has one lyrics block per file, bound to **one** track through `trackChoice` (PyGuitarPro `Lyrics.trackChoice`, [models.py](https://github.com/Perlence/PyGuitarPro/blob/master/src/guitarpro/models.py)). Whether the lyrics sit on the vocal track depends on the author. alphaTab has per-beat lyric test files for GP5, GPX and GP7 (`beat-text-lyrics.gp5`, `lyrics-template.gpx`, `beat-lyrics.gp`). feedBack notes that vocal tracks in GP files are often written on a guitar-model track ([gp2rs_gpx.py](https://github.com/got-feedBack/feedBack/blob/main/lib/gp2rs_gpx.py)). |
| **MusicXML** | **Yes.** `<lyric>` elements sit on individual notes, with verses, melismas and syllable joins. | alphaTab carries the MusicXML test-suite lyric files 61a–61h, 42a and 43f ([tree](https://github.com/CoderLine/alphaTab/tree/main/packages/alphatab/test-data/musicxml-testsuite)). music21 parses them (`xmlToLyric`, [xmlToM21.py](https://github.com/cuthbertLab/music21/blob/master/music21/musicxml/xmlToM21.py)). |
| **MIDI** (.mid) | Partly. Lyric meta events (FF 05) are aligned to notes **by tick only**, and there is no string/fret data. | music21 imports lyric events onto notes (`lyricTimingsFromEvents`, `.lyric =` in [midi/translate.py](https://github.com/cuthbertLab/music21/blob/master/music21/midi/translate.py)). pretty_midi exposes `lyrics` ([pretty_midi.py](https://github.com/craffel/pretty-midi/blob/main/pretty_midi/pretty_midi.py)). mido has `MetaSpec_lyrics` ([meta.py](https://github.com/mido/mido/blob/main/mido/midifiles/meta.py)). |
| **Rocksmith CDLC vocals XML** | **Lyrics only.** The pitch field is unused and set to 254. | See "What changed". Guitar and bass arrangements are fine, but there is no melody pitch. |
| **Rock Band-style MIDI** (RB, YARG, Clone Hero `.mid`) | Pitched vocals: **yes**. Readable guitar/bass parts: **no**. | YARG.Core reads `PART VOCALS` notes in the MIDI range 36–84 as vocal pitches ([MidiVocalPreparser.cs](https://github.com/YARC-Official/YARG.Core/blob/master/YARG.Core/Song/MidiPreparsers/MidiVocalPreparser.cs); LGPL-3.0, 39 stars, last commit 2026-12-06). The guitar and bass charts are 5-lane game gems, not real notes. Pro Guitar/Bass tracks are **not verified**. |
| **TuxGuitar** (.tg) | Yes. It has a per-track lyric model (`TGLyric.java`) and **does export MusicXML, including lyrics** (`MusicXMLSongWriter.java`, `MusicXMLLyricWriter.java`, [tree](https://github.com/helge17/tuxguitar/tree/master/desktop/TuxGuitar-musicxml)). | This **corrects** the 2026-12-06 existing-tools report, which said, citing Wikipedia, that MusicXML was not in TuxGuitar's export list. It settles the conflict between the two reports in favor of the open-source report. Whether the export works on real surf files is not tested. |

**Parsers and renderers:**

- **alphaTab** (MPL-2.0) has a `Lyrics` model with a start bar and syllable chunks in Guitar Pro format ([Lyrics.ts](https://github.com/CoderLine/alphaTab/blob/main/packages/alphatab/src/model/Lyrics.ts)). It also has a `LyricsGlyph` renderer that draws lyrics under the staff, with test data for GP5, GPX, GP7 and MusicXML. It is the one tool that reads GP and renders guitar, bass and vocal melody with lyrics together.
- **music21** (BSD-3) reads lyrics from MusicXML and from MIDI lyric events. It cannot read Guitar Pro, so the path is GP to TuxGuitar MusicXML export to music21, or PyGuitarPro.
- **PyGuitarPro** (LGPL-3.0) reads GP3–5 lyrics (`Lyrics` with `LyricLine`s and `trackChoice`) and the vocal track's notes. It does not read GPX or GP7+.
- **feedBack** (AGPL-3.0, last commit 2026-07-23):
  - Converts a GPX vocal track to a Rocksmith vocals XML for its karaoke highway.
  - Has a helper, `convert_vocal_track_to_pitch_sidecar`, that takes per-syllable pitch from the tab author's notes. Its own docstring says "nothing in this module calls this helper yet".
  - Its other pitch path runs CREPE on an audio stem through a remote demucs server ([vocal_pitch.py](https://github.com/got-feedBack/feedBack/blob/main/lib/vocal_pitch.py)). It also has WhisperX lyric transcription ([lyrics_transcribe.py](https://github.com/got-feedBack/feedBack/blob/main/lib/lyrics_transcribe.py)).
  - So its symbolic vocal-pitch support is partial.
- **Rocksmith2014.NET** (MIT) reads and writes the vocals XML, which holds lyrics and timing only.
- **Not checked:** OSMD and Verovio lyric rendering, and slundi/guitarpro (Rust) lyric support.

**Best format for guitar + bass + vocal melody:** a **Guitar Pro (GP7 `.gp` or GP5) or MusicXML file with a dedicated pitched vocal track and lyrics attached to it**, rendered with alphaTab and analyzed through music21 via MusicXML.

- **Fallback 1: CDLC.** It gives guitar, bass, sections and chord names, plus timed lyrics with no pitch, and it needs decryption.
- **Fallback 2: Rock Band MIDI.** It gives a pitched vocal line with lyrics, but no readable guitar or bass.
- **Objection:** the format is only as good as the transcription. Whether a given GP file has a vocal track, and whether its lyrics sit on that track, is up to the author, and nobody checks it.

## Updated rankings

### Commercial tools (from the existing-tools report)

| Tool | 2026-12-06 role | Change on 2026-12-07 |
|---|---|---|
| Hooktheory TheoryTab | Only tool with Roman numerals and section labels; "chords and melody only" was a gap | **Moves up.** Melody plus harmony now covers the third priority, the singable line. It still has no guitar or bass parts. Whether it shows lyrics is **not verified**. |
| Soundslice | Co-leader; drums were one of its listed strengths | Still a co-leader for reading parts. The drum strength no longer matters. Lyric display is **not verified**. |
| Guitar Pro 8 | Co-leader, native Mac, one-time price | Still a co-leader. It edits and plays vocal tracks with lyrics (GP format, above). |
| Songsterr | Named practical source because it supplies drums | **Loses its drums edge.** Whether it is still worth Plus depends on the other agent's source survey. |
| Rocksmith+ | Penalized partly for "no drums mentioned" | That penalty is gone, but no official Mac support and no export still rule it out. |
| Moises, Chord ai, Chordify, Capo | Audio tools | No change. A vocal stem gives audio, not notation. |

**Closest commercial tool:** still none covers form, parts and function together. For this learner on a Mac, **Guitar Pro 8 or Soundslice** remain the parts viewers, and **TheoryTab** is now the clear second half for melody and harmony.

### Open source (from the open-source report)

- **Closest open-source project: still feedBack.** The reason has changed. Drums no longer count. It now matters because it reads loose Rocksmith XML including vocals, turns GPX vocal tracks into lyrics, and has an unwired symbolic vocal-pitch helper. It still has no harmonic analysis. AGPL applies if code is copied.
- **Building blocks, re-ranked:**
  1. **alphaTab**: unchanged at first. The new reason is GP3–GP8 plus MusicXML plus lyrics rendering, with no drums argument.
  2. **music21**: unchanged. It reads lyrics from MusicXML and MIDI, and does the Roman-numeral analysis.
  3. **TuxGuitar as the converter**: moves up. Its MusicXML export with lyrics is confirmed in source, giving a GP to MusicXML to music21 bridge for every GP version. PyGuitarPro covers GP3–5 only.
  4. **Rocksmith2014.NET**: **new in the list**, for reading user-owned CDLC guitar, bass, sections and chord names. Use it only as an external tool the user runs, because of the open decryption question.
  5. **When-in-Rome**: unchanged, as evaluation data.
- **Dropped:** its-mytabs moves to reference only, as a UI to study. Its value never depended on drums, but it has no lyric- or analysis-specific code (not re-checked).

### Rejection criterion 2, restated

The source must give the guitar and bass parts for a surf song without audio transcription, plus the vocal melody where the song has one. It should be checked against the other agent's source survey.

**Open checks:**

- Do Songsterr and Ultimate Guitar downloads include vocal tracks with lyrics? (Left to the other agent.)
- Does any real CDLC store a true pitch in `note`?
- Does older-toolkit CDLC pack plain XML?
- Does TuxGuitar's MusicXML export keep lyrics on real surf files?
