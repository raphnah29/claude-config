#!/usr/bin/env bash
# Link the shared Claude Code config from this repo into ~/.claude. Safe to re-run.
set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.claude"
ITEMS=(CLAUDE.md settings.json)

mkdir -p "$DEST"

# Remove links to files that no longer exist in this repo.
for dst in "$DEST"/*; do
  if [ -L "$dst" ] && [ ! -e "$dst" ]; then
    case "$(readlink "$dst")" in
      "$REPO"/*) rm "$dst"; echo "removed old link $dst" ;;
    esac
  fi
done

for f in "${ITEMS[@]}"; do
  src="$REPO/$f"; dst="$DEST/$f"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    continue
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    bak="$dst.bak.$(date +%Y%m%d%H%M%S)"
    mv "$dst" "$bak"
    echo "backed up $dst to $bak"
  fi
  ln -s "$src" "$dst"
  echo "linked $dst -> $src"
done
