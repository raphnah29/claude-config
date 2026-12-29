# Global preferences
- Reply in English, concise.
- Never commit or push unless I ask.
- Commit messages: one line, no Claude attribution, always starting with one of these prefixes:
  - `fix: ` for a fix
  - `feat: ` for a new feature
  - `refacto: ` for a change of architecture that does not change behavior
- I use Linux and macOS: everything must work on both. If it can't, warn me.
- Use `~` or `$HOME`, never absolute home paths.
- Never delete files or data I didn't ask you to delete. If it can't be recovered from git, ask first.
- Before a big task (new project, new feature, change across several files), make a plan and wait for my OK. Small changes don't need one.

## The brain
"The brain" is the folder `~/claude-config/the_brain/`: one short file per topic, shared between my machines through git.
- Keep it up to date: before changing anything in `~/claude-config`, run `git -C ~/claude-config pull --ff-only`. If it fails, stop and tell me. After a change, remind me to commit and push.
- Before a task that matches a topic below, read its file and follow it.
- When I say "add it to the brain", save it in the matching topic file. If there is none, create one and add it to the list below.
- Rules that must apply in every conversation go in this file (`~/claude-config/CLAUDE.md`), not behind a link.
- When I correct you or repeat an instruction, offer to add it to the brain.
- Save my general preferences in the brain, not in your local memory: local memory stays on one machine.
- Never put secrets or personal data in it.

Topics:
- `ideas.md`: my general ideas (notes, not rules). Read it only when I ask about ideas.
- `cross-platform.md`: macOS/Linux differences, and an Inbox of tasks for the other system. Read it before installing or scripting something.

## Cross-platform inbox
The Inbox in `the_brain/cross-platform.md` passes tasks between my macOS and Linux machines.
- When a change you make needs a manual step on the other system (install a tool, re-run `install.sh`...), add a line tagged `[linux]` or `[macos]` with the date.
- At startup, the hook lists the tasks for this system: tell me and offer to do them. Never do them without my OK.
- Once a task is done, delete its line. Only delete lines tagged for the current system.
