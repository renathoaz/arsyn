---
description: "Activate freeze mode — block Edit/Write operations outside specified directories until deactivated"
---

Ask the user: "Which directories are in scope for this session? I'll block all edits outside them."

Once the user specifies directories, enforce these rules:
- Only allow Edit and Write operations on files within the specified directories
- If about to edit a file outside scope, STOP and inform the user: "⚠️ This file is outside the frozen scope. Allowed directories: [list]. Should I proceed anyway?"
- Keep a mental list of the allowed directories

The user can say "unfreeze" or "freeze off" to deactivate this restriction.
This mode stays active for the entire session until explicitly deactivated.
