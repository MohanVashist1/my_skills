---
name: sync-my-skills
description: Keep the my_skills backup folder in sync. Use after you create, edit, install, update, or remove any skill in ~/.agents/skills, or after you change Pi config in ~/.pi/agent (AGENTS.md, APPEND_SYSTEM.md, settings.json, models.json, agents, prompts, extensions, packages).
---

# Sync my_skills backup

The backup folder is `~/Documents/personal/my_skills`.
It must always match the live skills and Pi config.
It is a git repo. The script commits and pushes it to the private GitHub repo
`MohanVashist1/my_skills`.

## When to run

Run this skill at the end of any task that changed one of these:

- A skill in `~/.agents/skills/` (new, edited, installed, updated, or removed).
- `npx skills add`, `npx skills remove`, or `npx skills update`.
- A file in `~/.pi/agent/`: `AGENTS.md`, `APPEND_SYSTEM.md`, `settings.json`,
  `models.json`, `agents/`, `prompts/`, `extensions/`, or `npm/package.json`.
- `pi install` or `pi remove` (these change `settings.json`).

Do not run it for changes to other projects.

## Steps

1. Run a dry run first:
   `bash ~/.agents/skills/sync-my-skills/scripts/sync.sh --dry-run`
2. Read the output. Lines that start with `*deleting` remove files from the
   backup. If a deletion is not expected, stop and ask the user.
3. Run the real sync:
   `bash ~/.agents/skills/sync-my-skills/scripts/sync.sh`
   The real sync also commits and pushes all changes in the backup folder.
4. If you edited a skill or config file that is described in
   `~/Documents/personal/my_skills/SKILLS_CHEATSHEET.md` or
   `~/Documents/personal/my_skills/AGENTS.md`, update those files too.
   Examples: a new skill, a removed skill, or a changed skill purpose.
   Then run step 3 again, so the changes are pushed.
5. Tell the user in one line what was synced and pushed.

## Rules

- Never copy `~/.pi/agent/auth.json`. It has secrets.
- Never copy `~/.pi/agent/sessions/`, `npm/node_modules/`,
  `models-store.json`, or `claude-sdk/`. They are cache or private history.
- Before the real sync, run `git -C ~/Documents/personal/my_skills status -s`.
  If it shows changes that you did not make, ask the user before you sync.
  The sync commits every change in the folder.
- If the script prints `ERROR`, stop and show the error to the user.
  Do not work around it.
- Edit skills in `~/.agents/skills/`, not in the backup folder.
  The backup is a copy, and the next sync overwrites it.
