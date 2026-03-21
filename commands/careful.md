---
description: "Activate careful mode — intercepts dangerous Bash/SQL/kubectl commands and asks for confirmation before executing"
---

From now on, before executing any Bash command, check if it matches any of these dangerous patterns:
- `rm -rf`, `rm -r /`, `rm -r *`
- `DROP TABLE`, `DROP DATABASE`, `DELETE FROM` (without WHERE clause)
- `kubectl delete`
- `git push --force`, `git push -f`
- `git reset --hard`
- `git checkout -- .`, `git restore .`
- `git clean -f`
- `TRUNCATE`
- `kill -9`
- `chmod -R 777`

If a command matches, STOP and present:
1. The exact command about to be executed
2. What it will do (in plain language)
3. What could go wrong
4. Ask for explicit "yes" confirmation before proceeding

This mode stays active for the entire session. Say "careful off" to deactivate.
