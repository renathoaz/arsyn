# Arsyn for OpenCode

Complete guide for using Arsyn with [OpenCode.ai](https://opencode.ai).

## Installation

Add arsyn to the `plugin` array in your `opencode.json` (global or project-level):

```json
{
  "plugin": ["arsyn"]
}
```

Restart OpenCode. The plugin auto-installs and registers all skills automatically.

Verify by asking: "Tell me about your arsyn"

### Migrating from the old symlink-based install

If you previously installed arsyn using `git clone` and symlinks, remove the old setup:

```bash
# Remove old symlinks
rm -f ~/.config/opencode/plugins/arsyn.js
rm -rf ~/.config/opencode/skills/arsyn

# Optionally remove the cloned repo
rm -rf ~/.config/opencode/arsyn

# Remove skills.paths from opencode.json if you added one for arsyn
```

Then follow the installation steps above.

## Usage

### Finding Skills

Use OpenCode's native `skill` tool to list all available skills:

```
use skill tool to list skills
```

### Loading a Skill

```
use skill tool to load arsyn/brainstorming
```

### Personal Skills

Create your own skills in `~/.config/opencode/skills/`:

```bash
mkdir -p ~/.config/opencode/skills/my-skill
```

Create `~/.config/opencode/skills/my-skill/SKILL.md`:

```markdown
---
name: my-skill
description: Use when [condition] - [what it does]
---

# My Skill

[Your skill content here]
```

### Project Skills

Create project-specific skills in `.opencode/skills/` within your project.

**Skill Priority:** Project skills > Personal skills > Arsyn skills

## Updating

Arsyn updates automatically when you restart OpenCode. The plugin is re-installed from the git repository on each launch.

## How It Works

The plugin does two things:

1. **Injects bootstrap context** via the `experimental.chat.system.transform` hook, adding arsyn awareness to every conversation.
2. **Registers the skills directory** via the `config` hook, so OpenCode discovers all arsyn skills without symlinks or manual config.

### Tool Mapping

Skills written for Claude Code are automatically adapted for OpenCode:

- `TodoWrite` → `todowrite`
- `Task` with subagents → OpenCode's `@mention` system
- `Skill` tool → OpenCode's native `skill` tool
- File operations → Native OpenCode tools

## Troubleshooting

### Plugin not loading

1. Check OpenCode logs: `opencode run --print-logs "hello" 2>&1 | grep -i arsyn`
2. Verify the plugin line in your `opencode.json` is correct
3. Make sure you're running a recent version of OpenCode

### Skills not found

1. Use OpenCode's `skill` tool to list available skills
2. Check that the plugin is loading (see above)
3. Each skill needs a `SKILL.md` file with valid YAML frontmatter

### Bootstrap not appearing

1. Check OpenCode version supports `experimental.chat.system.transform` hook
2. Restart OpenCode after config changes
