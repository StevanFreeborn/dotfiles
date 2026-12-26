---
description: Resume work from the latest external handoff file
argument-hint: "[project-name]"
---

Resume work from an external handoff (no project-repo state files).

Steps:
1. Determine `<project-name>` from $ARGUMENTS if given; otherwise use the current repo/folder name.
2. Find the most recent handoff in `~/.local/share/opencode/handoffs/<project-name>/` (if none, say so and ask what to continue).
3. Read that handoff. Also read local project instructions (`AGENTS.md` / `APPEND_SYSTEM.md` context) if present.
4. Verify current state before acting (e.g. `git status`, and run the most relevant test/check mentioned in the handoff when safe).
5. Continue from "Next steps" item 1. Do not redo completed work unless verification shows it is missing/broken.
6. Keep the handoff updated outside the repo as milestones complete.
