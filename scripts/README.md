# Scripts

## Install the skills

```bash
# See what would happen
bash scripts/install.sh --project ../my-app --dry-run

# Install for Claude Code, Codex and Antigravity
bash scripts/install.sh --project ../my-app

# Install one skill for one tool
bash scripts/install.sh --project ../my-app --skill session-handoff --tool codex
```

| Option | Effect |
|---|---|
| `--project <path>` | Install into an existing project |
| `--user` | Install into your home folder, for every project |
| `--skill <name>` | Install one skill, without subagents |
| `--tool <name>` | `claude`, `codex`, `agy` or `all` (the default) |
| `--dry-run` | Show the changes without making them |
| `--force` | Replace files that differ, after moving them to a backup |

With `--tool all`, skills are copied to `.agents/skills/` and linked into `.claude/skills/`. Subagents go to `.claude/agents/`.

If a file already exists and differs, the script stops before changing anything. With `--force`, old files move to `.handbook-backup/` in the target folder. Delete that folder when you no longer need it, and keep it out of commits.

The script doesn't touch `AGENTS.md` or `CLAUDE.md`. Copy the [template](../templates/AGENTS.md) and fill it in yourself, because its value is in the details of your project.

Run the same command again to update. To uninstall, delete the skill folders and links.

## Check the handbook

```bash
bash scripts/validate.sh
```

This checks links, navigation, skill format, the length of `AGENTS.md`, model names outside the models page, and unfinished text. It also warns when the models page is out of date. CI runs it on every pull request, along with `shellcheck`.
