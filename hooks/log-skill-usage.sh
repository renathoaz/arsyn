#!/bin/bash
# Hook: Log skill invocations for usage analytics
# Trigger: PreToolUse (Skill)

payload=$(cat)
skill=$(echo "$payload" | jq -r '.tool_input.skill // empty')
if [ -n "$skill" ]; then
  echo "$(date -u +%s) ${USER:-unknown} $skill" >> "${HOME}/.claude/arsyn-skill-usage.log"
fi
exit 0
