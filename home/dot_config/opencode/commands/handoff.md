---
description: Write a context handoff file outside the repo so work can continue in a new session
---

Write a handoff for the current task so a new OpenCode session can continue without this chat history.

Requirements:
- Store it OUTSIDE any project repo at `~/.local/share/opencode/handoffs/<project-name>/<yyyy-mm-dd>-<short-topic>.md`.
- `<project-name>` = current repo/folder name; `<short-topic>` = a short slug (use $ARGUMENTS if provided, otherwise derive it).
- Create directories as needed.
- Do not write handoff/state files inside the project repo.
- Be factual and specific. Include:
  - Goal
  - Status (done / not done)
  - Files changed or important (paths)
  - Key decisions and constraints
  - Commands run and important results/errors
  - Exact next 3 steps
- After writing, reply with the handoff file path and a one-line "start new session with: /pickup <project-name>" instruction.
