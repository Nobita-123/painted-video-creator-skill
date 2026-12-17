# Painted Video Creator Skill

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Muse](https://img.shields.io/badge/Muse-Skill-blue.svg)](#install)
[![Claude](https://img.shields.io/badge/Claude-Skill-blue.svg)](#install)

Create videos on **any topic** with your AI agent, in one proven painted
documentary style. History film, story, explainer, documentary, motivational
video, product story, biography, science video — **whatever you want to
create, you create it in this style.**

You name the topic. Your agent researches it, outlines it in chapters or
sections, writes the script, voices it with a deep English voiceover,
generates painted still images for every beat, animates them with slow pans,
zooms and crossfades — **the image changes every 2–3 seconds** — lays a low
cinematic music bed under the voice, verifies every section, and delivers one
finished 1920×1080 video as a download link.

**Zero cost.** The whole pipeline runs on free, open-source tools. No paid API
keys, no credits, no subscriptions.

## Examples — same style, any topic

- **History film** — *Genghis Khan: The Orphan Who Conquered the World*,
  *Hannibal: Elephants Over the Alps*, *Alexander the Great* (the films this
  style was proven on)
- **Explainer** — "How black holes actually work", 10 minutes
- **Story** — an original short story or a famous tale retold, 15 minutes
- **Documentary** — the rise and fall of a company, a city, an invention
- **Motivational** — a life story told for maximum emotional payoff
- **Product story** — your product's journey, told like a film, for a pitch
  or a channel

## The style

- **Painted stills + code motion** — classical oil-painting look, Ken Burns
  pans/zooms and crossfades on every shot. Visible motion everywhere, never a
  static slideshow.
- **Fast cutting** — a new image every 2–3 seconds, cut on voiceover beats.
- **Deep English voiceover** — low, resonant documentary voice.
- **Music under the voice** — cinematic bed kept ~18–22 dB below the
  voiceover, ducked under speech. The voice is always clearly on top.
- **No audio doubling** — a mandatory left/right correlation check before
  delivery; the classic `adelay` bug that causes echoing narration is
  explicitly banned.
- **Hook + structure + turning points** — suspenseful opening, chapters or
  sections scaled to the length, each built around its decisive moments.
- **Clean imagery** — no religious symbols or imagery in the generated
  paintings, subject-accurate scenes, people-heavy images checked visually
  before rendering.

Honest limit: painted stills with camera motion cannot do true 3D character
animation (walking, fighting, talking on camera). The motion is the camera
moving over paintings — that *is* the style, and with 2–3 second cutting and
strong narration it holds viewers for an hour.

## Install

### Option A — give your Muse the repo link (easiest)

Paste the GitHub link into your Muse chat and say:

> Install this skill for me: \<repo link\>

Muse clones it into `~/workspace/custom-skills/painted-video-creator/` and is
ready to go.

### Option B — clone it yourself

```bash
git clone <repo-url> ~/workspace/custom-skills/painted-video-creator
```

### Option C — install script

```bash
git clone <repo-url> painted-video-creator-skill
cd painted-video-creator-skill
./install.sh            # installs for Muse (~/workspace/custom-skills/painted-video-creator)
./install.sh --target claude   # or ~/.claude/skills/painted-video-creator
```

## First run: the toolset installs itself

The first time you ask for a video, your agent checks what video tools you
already have and installs only what's missing — all free, all into your
workspace, nothing system-wide:

| Tool | What it's for |
|---|---|
| Node 22+ & FFmpeg | prerequisites |
| [Hyperframes](https://github.com/hyperframes/hyperframes) | HTML/CSS/JS scenes → MP4; the main renderer for the painted videos |
| [Remotion](https://www.remotion.dev) + 14 official `remotion-*` skills | smoothest motion graphics, kinetic text, captions |
| [ffmpeg-skill](https://github.com/kajisho5/ffmpeg-skill) | correct FFmpeg recipes for every cut/join/loudness/export step |
| [video-shotcraft](https://github.com/Vincentwei1021/video-shotcraft) | 124 cinematic shot recipes, sound design |
| [OpenMontage](https://github.com/OpenMontageInc/OpenMontage) | real-footage montages from free stock/open archives |
| [directing-stickman-videos](https://github.com/kaomei/stickman-video-director) | stickman explainer videos, local zero-cost render |

Each install is verified (doctor/version check) before moving on. If one tool
fails, the agent says so and continues with what works — Hyperframes (or plain
FFmpeg) plus ffmpeg-skill is enough to make a video.

## Ask for a video

Just say what you want:

> Make me a history film about the Ottoman Empire, about 60 minutes.

> Explainer video on how black holes work, 10 minutes, English.

> A motivational story video about a boxer who never gave up, 5 minutes.

Your agent will ask what you want to create, the topic, length, purpose and
audience (English voiceover by default), show you an outline with the opening
hook for approval, then build: research → script → voiceover → painted stills
per beat → section renders → verification (transcript vs. script,
frame-vs-voiceover sweep, audio-doubling check, levels) → stitch → final
check → **one message with a direct download link** (Google Drive preferred)
when the video is done.

## Repo layout

```
SKILL.md                      the skill — complete on its own
references/style-guide.md     deeper style/pipeline notes
install.sh                    one-command install
LICENSE                       MIT
```

`SKILL.md` is self-contained: an agent that reads only that file can install
the toolset and produce a video in this style, on any topic. The reference
file is bonus depth, not a requirement.

## License

MIT — use it, fork it, make videos with it.
