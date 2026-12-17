---
name: painted-video-creator
description: 'Create videos on ANY topic in a proven painted documentary style: painted still images with code motion changing every 2-3 seconds, deep English voiceover clearly louder than a low background music bed, suspenseful hook opening, chapter/section structure scaled to length. History films, stories, explainers, documentaries, motivational videos, product stories — whatever the user wants to create, create it in this style. Use whenever the user asks to make a video, film, documentary, explainer or narrated story. On first use, installs the zero-cost video toolset (Hyperframes, Remotion + remotion skills, ffmpeg-skill, video-shotcraft, OpenMontage, directing-stickman-videos) before building.'
---

# Painted Video Creator

Create videos on **any topic the user asks for** — a history film, a story, an
explainer, a documentary, a motivational video, a product story, a biography,
a science video, anything — in one proven style: **painted still images
brought to life with code motion** (slow pans, zooms, crossfades), a **deep
English voiceover**, and a **low cinematic music bed** under the voice. The
image changes every 2–3 seconds, every shot visibly moves, and the content is
structured in chapters or sections built around turning points.

This style was proven on long-form films like *Alexander the Great*,
*Napoleon: Eagles in the Snow*, *Hannibal: Elephants Over the Alps* and
*Genghis Khan: The Orphan Who Conquered the World* — but the topic is whatever
the user wants. The style is the product; the subject is theirs.

This skill is complete on its own. Follow it end to end and you will produce a
finished video. `references/style-guide.md` has extra depth if you want it.

**Honest limit, state it once when relevant:** painted stills + code motion
cannot create true 3D character motion (characters walking, fighting, talking
on camera). The motion is camera motion over paintings — pans, zooms,
parallax, crossfades. That is the style, and it works because the cutting is
fast and the voiceover carries the drama. Never promise true character
animation from this pipeline, and never deliver a static slideshow pretending
to be this style.

---

## 1. First use: install the video toolset

On the first run of this skill, check what is already installed and install
only what is missing. Everything here is free and open source; **no paid API
keys are required** for the zero-cost path. Install into the workspace
(`~/workspace/tools/` for tools, `~/workspace/custom-skills/` for skills),
never system-wide. Verify each tool after installing it, and report what was
installed vs. already present.

### Prerequisites

- **Node 22+** — check `node --version`. If missing or older, install a current
  Node LTS (e.g. via `nvm install 22` or the platform package manager).
- **FFmpeg** (with ffprobe) — check `ffmpeg -version`. If missing, install via
  the platform package manager (`apt install ffmpeg`, `brew install ffmpeg`).
- **Python 3.10+** — check `python3 --version` (needed by ffmpeg-skill and
  OpenMontage).

### Hyperframes — the workhorse renderer

HTML/CSS/JS scenes rendered to MP4. This is the main engine for the painted
videos: pans, zooms, parallax, animated text and maps are just web scenes.

```bash
cd ~/workspace/tools   # create if needed
# Hyperframes runs via npx; no global install needed:
npx hyperframes doctor
```

- `npx hyperframes doctor` must pass (FFmpeg, Node, Chrome). If the Chrome
  Headless Shell download stalls or hangs — a known issue, it can sit forever
  downloading from Google storage — **do not keep retrying it**. Use a
  Playwright Chromium instead:

  ```bash
  npx playwright install chromium   # if no Playwright Chromium exists yet
  export HYPERFRAMES_BROWSER_PATH="$(ls -d ~/.cache/ms-playwright/chromium-*/chrome-linux64/chrome | head -1)"
  npx hyperframes doctor   # should now show: ✓ Chrome env: ...
  ```

  Set `HYPERFRAMES_BROWSER_PATH` for **every** hyperframes command.
- On some systems the home directory being group-writable makes hyperframes
  refuse its cache dir; `chmod go-w ~` fixes it.
- Optional extras (whisper-cpp, Kokoro TTS, MusicGen) are **not** needed — skip
  them; your built-in TTS/transcription tools cover voice work.

### Remotion + the official remotion-* skills

React-based programmatic video — the smoothest motion graphics, kinetic text
and transitions. Use it when a scene needs more polish than a Hyperframes
scene, and for captions.

```bash
mkdir -p ~/workspace/tools/remotion && cd ~/workspace/tools/remotion
npx create-video@latest --yes --blank --no-tailwind .
npx remotion render   # smoke test: produces out/MyComp.mp4
```

Install the 14 official skills from the `remotion-dev/skills` repo into
`~/workspace/custom-skills/` (one folder per skill, each with its SKILL.md):
`remotion-best-practices`, `remotion-captions`, `remotion-create`,
`remotion-docs`, `remotion-elements`, `remotion-interactivity`,
`remotion-license`, `remotion-maps`, `remotion-markup`,
`remotion-multimedia`, `remotion-render`, `remotion-saas`,
`remotion-studio`, `remotion-upgrade`.

```bash
git clone https://github.com/remotion-dev/skills ~/workspace/tools/remotion-skills
# copy each skill folder into ~/workspace/custom-skills/<name>/
```

### ffmpeg-skill — correct FFmpeg recipes

Every cut, join, loudness and export step goes through this. **Read its
SKILL.md before any ffmpeg work** and prefer its lossless-first recipes
(no re-encode where a stream copy suffices).

```bash
git clone https://github.com/kajisho5/ffmpeg-skill ~/workspace/tools/ffmpeg-skill
cp -r ~/workspace/tools/ffmpeg-skill ~/workspace/custom-skills/ffmpeg-skill
cd ~/workspace/custom-skills/ffmpeg-skill
python3 scripts/_contract.py doctor   # verify: capabilities available, 0 required missing
```

### video-shotcraft — cinematic shot recipes

124 shot recipe cards, the Ink Press template, beat sync and sound design.
Useful for single cinematic shots, title sequences and music/SFX choices.

```bash
git clone https://github.com/Vincentwei1021/video-shotcraft ~/workspace/tools/video-shotcraft
cp -r ~/workspace/tools/video-shotcraft ~/workspace/custom-skills/video-shotcraft
# verify: SKILL.md, template/TEMPLATE.md and references/ present and readable
```

(No build step — it is a skill library; rendering goes through Remotion.)

### OpenMontage — real-footage montages

Agent-driven video maker that builds a corpus from free stock footage and open
archives and edits a timeline. Use it when a video wants a share of real
footage mixed with the paintings (e.g. real location shots). Zero-key demos
render fine; cloud providers need API keys and are **not** part of the
zero-cost path — never ask the user for keys to use this skill.

```bash
git clone https://github.com/OpenMontageInc/OpenMontage ~/workspace/tools/openmontage
cd ~/workspace/tools/openmontage
make setup
make demo-list   # verify: lists the zero-key demos
```

### directing-stickman-videos — stickman explainers

Stick-figure animated videos (faceless YouTube/Shorts). Its Code Engine
renders locally at zero cost. Not needed for the painted videos themselves,
but part of the standard toolset.

```bash
git clone https://github.com/kaomei/stickman-video-director ~/workspace/tools/stickman-video-director
cp -r ~/workspace/tools/stickman-video-director ~/workspace/custom-skills/directing-stickman-videos
cd ~/workspace/custom-skills/directing-stickman-videos
npm install
node scripts/autopilot.mjs doctor   # verify: all checks true
```

### After installing

Run each verification above. If a tool fails to install, say so plainly and
continue with what works — Hyperframes (or plain ffmpeg, see §4) plus
ffmpeg-skill is enough to make a video; the rest are upgrades, not blockers.
Never spend the user's money or ask for API keys as part of this setup.

---

## 2. Onboarding: before building anything

Ask, briefly, with tappable options where your platform supports them:

1. **What do you want to create?** — the type of video (history film, story,
   explainer, documentary, motivational, product story, biography, science,
   anything else).
2. **Topic** — what is it about, specifically? (e.g. "the Ottoman Empire",
   "how black holes work", "the story of a small coffee brand")
3. **Target length** — e.g. 3 minutes, 10 minutes, 30 minutes, 60 minutes.
   Offer sensible options; longer videos are chaptered (see §3).
4. **Purpose and audience** — where will it be posted, who is it for, what
   should viewers feel or do after watching? (YouTube documentary, channel
   growth, client pitch, class project…)
5. **Language** — default **English** voiceover. Confirm; only change if the
   user asks for another language.

Then **research and outline before building**: research the topic (for factual
topics) or develop the story/angle (for creative ones), and present an outline
— sections/chapters, what each covers, rough minutes, the opening hook — for
the user's approval. Do not start rendering until the outline is approved.
Confirming topic, length and structure up front is what keeps a long build
from being rebuilt.

---

## 3. THE STYLE — exact, this is the point

Whatever the topic, the style never changes:

### Picture

- **Painted still images** in a consistent painterly, cinematic style —
  oil-painting / classical illustration look, dramatic light, detail accurate
  to the subject (period clothing and architecture for history, plausible
  scenes for stories and explainers). One consistent style across the whole
  video; generate a style reference first and match every image to it.
- **Code motion on every shot**: slow Ken Burns pan or zoom (alternate
  direction), crossfades between shots, subtle parallax where the renderer
  supports it. Hyperframes scenes where available, otherwise ffmpeg
  `zoompan` + `xfade`.
- **The image changes every 2–3 seconds.** Cut on voiceover beats — a new
  image for each new phrase, name, place or turn in the story. Visible motion
  in every shot; **never a static slideshow**, never a frozen frame held
  while narration runs.
- **1920×1080**, 16:9, landscape (unless the user asks for vertical/shorts).
  Generate stills at or above that resolution so zooms stay sharp.
- **No religious imagery in generated images** — no tilak/forehead marks, no
  saffron or orange religious robes, no bald monk figures, no religious
  symbols (bindis, cross pendants, crescent banners or flags, emblems,
  temple spires used as religious skyline markers, coins with crosses).
  Strip these even if a reference image contains them. Put the exclusions in
  every image prompt's negative instructions.
- **Check people-heavy generated images visually before rendering** — faces,
  hands, crowd scenes, wrong-period clothing, and any religious imagery that
  slipped in. Regenerate failures; do not render around them.

### Voice

- **Deep English voiceover** — a low, resonant documentary voice, measured
  pace, dramatic but clear. Use your TTS tool's deepest male voice; slow it
  slightly if it sounds rushed.
- The voiceover carries the video. Write it like a documentary script, not an
  essay: short sentences, present-tense tension at turning points, names and
  key facts spoken clearly.

### Music and audio mix — get this exactly right

- A **cinematic background music bed** (orchestral, strings/choir/piano, mood
  matched to the topic) runs under the whole video.
- **The voice is clearly louder than the music.** Keep the music roughly
  **18–22 dB below the voiceover**, ducked further under speech (sidechain
  ducking or manual volume automation). If a listener has to strain to hear
  a word, the music is too loud. Music may rise briefly in pauses between
  sections, then drop back under the voice.
- **NO audio doubling, ever.** Doubled/echoing narration (the same voice
  arriving twice, slightly offset) ruins a video. It is usually caused by
  delaying one channel of mono audio. Rules:
  - **Never bare `adelay` on mono audio.** If you must delay, use
    `adelay=<ms>:all=1` so every channel is delayed equally.
  - Keep the voice track mono-clean: one voice source, no duplicated track
    mixed back in at an offset, no stereo-widening echo effects on narration.
  - **Mandatory audio-doubling check before delivery** (see §5): extract left
    and right channels and correlate them; a strong correlation peak at a
    non-zero lag means doubling — find and fix the cause, re-render, re-check.

### Story structure — scaled to length

- **Suspenseful hook opening**: the first 30–60 seconds pose the central
  question or drop the viewer into the most dramatic moment ("In 1453, a
  21-year-old sultan stood before walls no army had breached in a thousand
  years…" / "What if everything you know about money is backwards?"), then
  rewind to the beginning. Never open with dry background.
- **Chapters/sections scaled to length**: a 3-minute video gets 3 beats
  (hook → build → payoff); a 10-minute video gets 3–4 sections; an hour gets
  5–8 titled chapters. Each section ends on a turn or open loop that pulls
  into the next.
- **Turning-point storytelling**: build each section around its decisive
  moments — decisions, discoveries, reversals, reveals — with rising tension,
  not a flat list of facts.
- End with the payoff: the answer, the legacy, the lesson, or the call to
  action the purpose (§2) calls for — in one strong closing passage.

---

## 4. Pipeline

Work in a dedicated folder per video, e.g. `~/workspace/<video-slug>/`, with
subfolders for `script/`, `audio/`, `images/`, `chapters/`, `stitch/`.
**Keep all intermediates in the workspace, never `/tmp`** (a restart wipes
`/tmp` and takes the build with it).

1. **Research / develop** the topic: for factual videos, key events, dates,
   people, places, turning points from reliable sources (note anything
   contested and present it fairly); for stories and creative videos, develop
   the arc, characters and beats.
2. **Outline** → user approval (see §2).
3. **Voiceover script**, section by section, written for the ear. Roughly
   130–150 spoken words per minute: a 3-minute video ≈ 420 words, a
   10-minute video ≈ 1,400 words, a 60-minute film ≈ 8,500 words.
4. **Voiceover**: TTS the script section by section with the deep voice.
   Listen-check / transcribe a sample before generating everything. Some TTS
   engines reject certain words or spellings — when a line fails, rephrase
   that line simply and retry; keep a note of substitutions so the script and
   audio stay in sync.
5. **Painted stills per beat**: break each section's voiceover into 2–3 second
   beats and generate one painted still per beat (a 10-minute video needs
   roughly 200–300 stills; reuse a still only with a different crop/motion,
   and never back-to-back). Consistent style, no religious imagery (§3).
   Visually check people-heavy images before rendering.
6. **Render sections separately**: for each section/chapter, build the scene
   (Hyperframes HTML/CSS/JS with the stills, Ken Burns motion and crossfades;
   or ffmpeg `zoompan`/`xfade` if Hyperframes is unavailable), lay the
   voiceover over it, add the ducked music bed, and render that section to
   its own MP4. One section at a time — **one heavy render at a time**;
   parallel renders exhaust RAM and crash.
7. **Verify each section** (§5) before moving on. Fix problems at section
   level; never stitch a broken section in and hope.
8. **Stitch** the verified sections into the final video (ffmpeg concat;
   lossless stream-copy concat if all sections share codec parameters, else
   one clean re-encode). Add section title cards if the length calls for them.
9. **Final verification** (§5), then **deliver**.

### Delivery

- Deliver the finished video as a **direct download link** — Google Drive
  preferred (upload the final MP4 and share the link), or another file host
  the user can actually download from. Large video files do not belong in
  chat attachments.
- **One finished message** with the download link, duration and resolution.
  No interim progress pings during the build unless the user asks for status
  — but if they do ask ("?"), answer with real part-by-part status (which
  sections are rendered/verified), because silence reads as stalled.
- Offer title/description/chapters/tags copy for the posting platform as a
  follow-up.

---

## 5. Verification — mandatory gates

Never claim a video or section is ready without passing these. Verify every
output file **exists on disk** (size > 0, ffprobe reads it) before claiming
anything is done — a reported success that never landed on disk is a failure.

Per section:

1. **Transcribe the voiceover** (faster-whisper or your transcription tool)
   and compare against the script: no missing lines, no garbled names/facts,
   no doubled phrases.
2. **Frame-vs-voiceover sweep**: sample frames across the section and check
   each image matches what is being said at that moment (right subject,
   setting, period; no religious imagery; no anachronisms).
3. **Audio-doubling check**: correlate left vs. right channel; any strong
   peak at non-zero lag = doubling. Also listen to a segment. Fix and
   re-render if found — this gate is not optional.
4. **Levels**: voiceover clearly above music (music ≈18–22 dB below voice);
   no clipping; consistent loudness across sections (target ≈ −14 LUFS
   integrated for YouTube).

Final video:

5. **Duration** matches the target length (±5%), **1920×1080**, H.264 + AAC,
   plays start to finish (probe + spot-check head/middle/tail).
6. Re-run the **audio-doubling check** and a levels check on the stitched
   file — stitching must not reintroduce either problem.

---

## 6. Production lessons (learned the hard way)

- **One heavy render at a time.** Parallel Hyperframes/ffmpeg renders exhaust
  RAM and crash with SIGABRT-style failures. Queue sections sequentially.
- **Intermediates in the workspace, never `/tmp`.** Restarts wipe `/tmp`.
- **Recover from file state after a restart.** Builds get interrupted; before
  redoing work, check which section files, audio and stills already exist and
  are verified, and resume from there.
- **Verify downloads and outputs on disk** before claiming a clip, section or
  video is ready.
- **Hyperframes Chrome download stalls** — use a Playwright Chromium via
  `HYPERFRAMES_BROWSER_PATH` (§1) instead of retrying the download.
- **Never bare `adelay` on mono audio** — `adelay=<ms>:all=1` (§3). This one
  bug produces the audio-doubling defect.
- **TTS word rejections**: some engines refuse certain words/spellings and
  never accept them on retry. Rephrase the line, note the substitution.
- **Check generated people images visually** — religious imagery, wrong-period
  dress and malformed faces/hands slip through prompts regularly.
- **Cut on voiceover beats.** If a shot feels like a slideshow, the fix is
  faster image changes (2–3 s) and visible motion, not more effects.
- **Zero-cost by default.** This whole pipeline runs free. If a step seems to
  need a paid tool, credit or API key, find the free path or ask the user
  first — never spend silently.
