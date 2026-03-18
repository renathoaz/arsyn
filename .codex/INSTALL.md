# Installing Arsyn for Codex

Enable arsyn skills in Codex via native skill discovery. Just clone and symlink.

## Prerequisites

- Git

## Installation

1. **Clone the arsyn repository:**
   ```bash
   git clone <your-arsyn-repo-url> ~/.codex/arsyn
   ```

2. **Create the skills symlink:**
   ```bash
   mkdir -p ~/.agents/skills
   ln -s ~/.codex/arsyn/skills ~/.agents/skills/arsyn
   ```

   **Windows (PowerShell):**
   ```powershell
   New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.agents\skills"
   cmd /c mklink /J "$env:USERPROFILE\.agents\skills\arsyn" "$env:USERPROFILE\.codex\arsyn\skills"
   ```

3. **Restart Codex** (quit and relaunch the CLI) to discover the skills.

## Migrating from old bootstrap

If you installed arsyn before native skill discovery, you need to:

1. **Update the repo:**
   ```bash
   cd ~/.codex/arsyn && git pull
   ```

2. **Create the skills symlink** (step 2 above) — this is the new discovery mechanism.

3. **Remove the old bootstrap block** from `~/.codex/AGENTS.md` — any block referencing `arsyn-codex bootstrap` is no longer needed.

4. **Restart Codex.**

## Verify

```bash
ls -la ~/.agents/skills/arsyn
```

You should see a symlink (or junction on Windows) pointing to your arsyn skills directory.

## Updating

```bash
cd ~/.codex/arsyn && git pull
```

Skills update instantly through the symlink.

## Uninstalling

```bash
rm ~/.agents/skills/arsyn
```

Optionally delete the clone: `rm -rf ~/.codex/arsyn`.
