# Cross-platform (macOS and Linux)

## Reference
Differences that stay true. Read before installing or scripting something.
- Packages: macOS `brew install <pkg>`; Linux `sudo apt install <pkg>` (or the distro's manager).
- Home: `/Users/<me>` on macOS, `/home/<me>` on Linux: always write `~` or `$HOME`.
- `sed -i`: macOS needs `sed -i ''`, GNU needs `sed -i`. Prefer a temp file or another tool.
- `date`: from epoch, macOS `date -r <s>`, Linux `date -d @<s>`. Prefer doing date math in `jq` or bash.
- `readlink -f`: OK on recent macOS and Linux.
- Scripts: `#!/usr/bin/env bash`; macOS ships an old bash 3.2, so avoid bash 4+ features (associative arrays, `${var,,}`).
- Status line and startup script need `jq` and `git` on both systems.

## Inbox
Tasks for one system, written by a session on the other. Tag each line `[linux]` or `[macos]`.
Only the session on that system deletes its own lines, once the task is done.
- [linux] Install jq so the status line works: `sudo apt install jq` (added 2026-12-29)
