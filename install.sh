#!/usr/bin/env bash
# Install the painted-video-creator skill for Muse or Claude.
# Usage: ./install.sh [--target muse|claude|all]   (default: muse)
set -e
SRC="$(cd "$(dirname "$0")" && pwd)"
TARGET="${2:-muse}"

install_to() {
  local dest="$1"
  mkdir -p "$dest/references"
  cp "$SRC/SKILL.md" "$dest/SKILL.md"
  cp "$SRC/references/style-guide.md" "$dest/references/style-guide.md"
  echo "Installed painted-video-creator -> $dest"
}

case "$TARGET" in
  muse)   install_to "$HOME/workspace/custom-skills/painted-video-creator" ;;
  claude) install_to "$HOME/.claude/skills/painted-video-creator" ;;
  all)
    install_to "$HOME/workspace/custom-skills/painted-video-creator"
    install_to "$HOME/.claude/skills/painted-video-creator"
    ;;
  *) echo "Usage: $0 [--target muse|claude|all]"; exit 1 ;;
esac
echo ""
echo "Done. Start a new agent session and say:"
echo "  Make me a history film about the Ottoman Empire, about 60 minutes."
echo "  (or any topic: explainer, story, documentary, motivational...)"
echo "On first use the skill installs the free video toolset (Hyperframes,"
echo "Remotion, ffmpeg-skill, video-shotcraft, OpenMontage, stickman director)."
