# Painted Video Creator — Style Guide (reference)

Extra depth for the `painted-video-creator` skill. `SKILL.md` is complete on
its own; this file expands the craft details behind each rule. The style is
topic-agnostic: history, story, explainer, documentary, motivational, product
story — the rules below apply the same way to all of them.

## Where the style was proven

Long-form English films built exactly this way: *Alexander the Great*
(~9 min), *Napoleon: Eagles in the Snow* (~6 min), *Hannibal: Elephants Over
the Alps* (~9 min), *Road to WW2 1931–39* (~2 h), *Genghis Khan: The Orphan
Who Conquered the World* (~61 min, ~91% painted / ~9% real footage). Same
recipe at every length and topic: painted stills, code motion, deep
voiceover, low music bed, chapter/section structure.

## Image generation

- **One style, locked early.** Generate 2–3 test stills first (a portrait, an
  action/crowd scene, a landscape) and get the look right before
  mass-generating: "classical oil painting, dramatic chiaroscuro light, muted
  earth tones with gold highlights, cinematic composition, subject-accurate
  detail". Reuse the same style phrase in every prompt; consistency is what
  makes 300 stills feel like one video.
- **Compose for motion.** Leave headroom in the direction of the pan; keep the
  subject off dead-center so a slow zoom-in feels like a push toward the
  drama. Generate larger than 1920×1080 when possible so zooms stay sharp.
- **Negative instructions in every prompt:** no text, no watermark, no
  anachronisms, no religious symbols or imagery (no tilak/forehead marks,
  bindis, cross pendants, crescent banners/flags, religious robes, monk
  figures, temple spires as skyline markers, emblems on coins/shields).
  Accuracy yields to this rule — strip the imagery even when the real scene
  would have contained it.
- **People are the failure mode.** Faces, hands and crowds are where
  generators slip: extra fingers, melted faces, wrong clothing, religious
  marks. Eyeball every people-heavy still before it enters a render. A bad
  still held for 3 seconds is very visible at 1080p.
- **Beat coverage.** One still per 2–3 second voiceover beat. Map stills to
  script lines in a manifest (section, line, image file, motion direction) so
  the frame-vs-voiceover sweep later is a lookup, not a guess. Reuse a still
  only with a different crop/motion and never back-to-back.

## Motion and cutting

- **2–3 seconds per image, cut on voiceover beats.** A new name, place,
  decision or reveal gets a new image. If narration runs long over one image,
  the video feels like a slideshow no matter how pretty the painting is.
- **Ken Burns variety:** alternate zoom-in / zoom-out / pan-left / pan-right;
  slow and smooth (a few percent of scale over the shot). Fast or jerky motion
  reads as cheap. Crossfade ~0.3–0.5 s between shots; hard cuts for shocks and
  action beats.
- **Hyperframes scenes** give the smoothest result (CSS transforms, parallax
  layers, animated maps and title cards). **ffmpeg fallback:** `zoompan` for
  motion + `xfade` for transitions — works fine, slightly less smooth. Either
  way, render section by section.
- **Title cards** at section starts (for longer videos): number + title over a
  darkened painting, 2–3 seconds, music rises briefly. This is where Remotion
  or video-shotcraft shot cards can add polish.

## Script writing

- Write for the ear: short sentences, concrete images, names repeated rather
  than pronouns when clarity needs it. ~130–150 words per spoken minute.
- **Hook first.** Open on the most dramatic moment or the central question,
  then rewind. "He was twenty-one years old, and the walls in front of him had
  not fallen in a thousand years." beats "Mehmed II was born in 1432." —
  and "What if everything you know about money is backwards?" beats "Today we
  will discuss personal finance."
- **Turning points, not lists.** Each section is built around decisions,
  discoveries and reversals with rising tension; facts serve the drama, not
  the reverse.
- **Section endings pull forward** — end on the consequence or the next open
  question, not a summary.
- **Close on the payoff** — the answer, the legacy, the lesson, or the call to
  action, in one strong passage.

## Voice and mix

- Deepest available male TTS voice, slightly slowed if rushed. Generate per
  section so a failed line only costs one section's audio.
- TTS engines sometimes reject specific words/spellings permanently. Rephrase
  simply, log the substitution, keep script and audio in sync for the
  transcript check.
- **Music bed:** cinematic orchestral (strings, low choir, piano), mood
  matched to topic, one mood per section, crossfaded between sections. Keep
  it **18–22 dB below the voiceover** and duck it further under speech
  (sidechain compression keyed to the voice, or volume automation). Let it
  breathe up only in transitions and the closing passage.
- **Audio doubling** is the signature defect of this pipeline: narration
  arriving twice, slightly offset, like an echo in a hall. Cause: delaying
  one channel of mono audio (bare `adelay`), or mixing a duplicated voice
  track back in. Prevention: `adelay=<ms>:all=1` always; one voice source;
  no widening/echo effects on narration. Detection: left/right channel
  cross-correlation — a strong peak at non-zero lag means doubling. Check
  every section and the final stitch. No exceptions.
- Loudness: ≈ −14 LUFS integrated, true peak ≤ −1 dBTP, consistent across
  sections so viewers never reach for the volume knob.

## Verification detail

1. **Transcript vs. script** (faster-whisper with word timestamps): catches
   missing/garbled lines and wrong names before viewers do.
2. **Frame-vs-voiceover sweep**: sample a frame every ~10 s per section;
   confirm the painting matches the words (subject, setting, period, no
   modern or religious imagery).
3. **Audio-doubling correlation check** per section and on the final file.
4. **Levels**: voice/music ratio, LUFS, clipping.
5. **File reality**: ffprobe duration/resolution/codecs; file exists on disk
   with non-zero size. A render that "succeeded" but left no file is a failed
   render.

## Production discipline

- One heavy render at a time (RAM). Queue sections sequentially.
- Intermediates in the workspace, never `/tmp`.
- Resume from file state after interruptions — check what exists and is
  verified before redoing anything.
- Deliver one finished message with a direct download link (Drive preferred);
  status only when asked, but then give real part-by-part status.
- Zero-cost throughout: if a step seems to need paid credits or API keys,
  find the free path or ask the user first.
