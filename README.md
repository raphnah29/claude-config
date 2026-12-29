# claude-config

Shared Claude Code configuration for Linux and macOS.

New machine:

```sh
git clone git@github.com:raphnah29/claude-config.git ~/claude-config
~/claude-config/install.sh
```

To sync: `git pull`, then re-run `install.sh` if files were added or removed.

Where to write things:

- `CLAUDE.md`: general rules, loaded in every conversation.
- `settings.json`: permissions, enforced by Claude Code.
- `the_brain/`: one file per topic, read only when needed. `CLAUDE.md` lists the topics.
- `the_brain/cross-platform.md`: macOS/Linux differences, and an Inbox of tasks for the other system (shown at startup by `startup.sh`).
- `<project>/CLAUDE.md`: rules for one project only (lives in that project's repo).
