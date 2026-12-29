#!/usr/bin/env bash
# SessionStart hook: sync the brain, then show Inbox tasks for this system.
# Works on macOS and Linux.

REPO="$HOME/claude-config"
INBOX_FILE="$REPO/the_brain/cross-platform.md"

if ! GIT_TERMINAL_PROMPT=0 GIT_SSH_COMMAND='ssh -o BatchMode=yes -o ConnectTimeout=5' \
  git -C "$REPO" pull --ff-only --quiet >/dev/null 2>&1; then
  echo "Startup sync: git pull failed in ~/claude-config, so the brain may be out of date. Tell the user."
fi

case "$(uname -s)" in
  Darwin) os=macos ;;
  Linux) os=linux ;;
  *) exit 0 ;;
esac

[ -f "$INBOX_FILE" ] || exit 0

# Lines like "- [linux] ..." inside the "## Inbox" section.
tasks=$(awk -v tag="[$os]" '
  /^## / { in_inbox = ($0 ~ /^## Inbox/) ; next }
  in_inbox && index($0, "- " tag) == 1 { print }
' "$INBOX_FILE")

if [ -n "$tasks" ]; then
  echo "Cross-platform inbox: tasks for this system ($os) in ~/claude-config/the_brain/cross-platform.md."
  echo "Tell the user about them and offer to do them; do nothing without their OK. Once one is done, delete its line."
  echo "$tasks"
fi
exit 0
