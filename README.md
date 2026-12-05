# my_skills

Backup of my agent skills and Pi config.
The `sync-my-skills` skill keeps this folder up to date. It also commits
and pushes to the private repo `MohanVashist1/my_skills` on GitHub.

## What is here

| Path | Copy of | Notes |
| --- | --- | --- |
| `AGENTS.md` | `~/.pi/agent/AGENTS.md` | Source file. Pi links to it. |
| `APPEND_SYSTEM.md` | `~/.pi/agent/APPEND_SYSTEM.md` | Output style rules. |
| `SKILLS_CHEATSHEET.md` | None | Which skill to use and when. |
| `skills/` | `~/.agents/skills/` | All skills. |
| `skills-lock.json` | `~/.agents/.skill-lock.json` | Sources. |
| `pi-agent/` | `~/.pi/agent/` | Settings, models, prompts, extensions. |

Not backed up: `auth.json` (secrets), `sessions/`, `npm/node_modules/`,
`models-store.json`, and `claude-sdk/` (cache or private history).

## Sync manually

```sh
bash ~/.agents/skills/sync-my-skills/scripts/sync.sh --dry-run
bash ~/.agents/skills/sync-my-skills/scripts/sync.sh
```

## Restore on a new computer

1. Install Pi, Node.js, git, and `gh`. Run `gh auth login`.
2. Clone this repo:

   ```sh
   gh repo clone MohanVashist1/my_skills ~/Documents/personal/my_skills
   ```

3. Restore the skills:

   ```sh
   mkdir -p ~/.agents/skills
   cp -R ~/Documents/personal/my_skills/skills/. ~/.agents/skills/
   cp ~/Documents/personal/my_skills/skills-lock.json ~/.agents/.skill-lock.json
   ```

4. Link the skills for Claude Code:

   ```sh
   mkdir -p ~/.claude/skills
   for s in ~/.agents/skills/*/; do
     ln -s "$s" ~/.claude/skills/"$(basename "$s")"
   done
   ```

5. Restore the Pi config:

   ```sh
   mkdir -p ~/.pi/agent
   cp -R ~/Documents/personal/my_skills/pi-agent/. ~/.pi/agent/
   cp ~/Documents/personal/my_skills/APPEND_SYSTEM.md ~/.pi/agent/
   ln -s ~/Documents/personal/my_skills/AGENTS.md ~/.pi/agent/AGENTS.md
   ```

6. Install the Pi packages: `cd ~/.pi/agent/npm && npm install`.
7. Log in again with `/login` in Pi. `auth.json` is not in the backup.
8. Start Pi and run `/reload`. Check that the skills load.
