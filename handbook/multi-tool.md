# Working across tools

This handbook covers Claude Code, Codex and Antigravity. Two shared formats make it practical to use all three on one project: `AGENTS.md` for project instructions and `SKILL.md` for skills.

## What each tool reads

| | Claude Code | Codex | Antigravity |
|---|---|---|---|
| Project instructions | `CLAUDE.md`; `AGENTS.md` under the conditions below | `AGENTS.md` | `AGENTS.md` or `GEMINI.md` |
| Instructions in subfolders | Loaded when it works there | Loaded from the repository root down to where you start | Not loaded below the workspace folder |
| Size guidance | Under 200 lines per file | 32 KiB combined by default | Each file is cut off above 24,000 bytes |
| Project skills | `.claude/skills/` | `.agents/skills/` | `.agents/skills/` |
| User skills | `~/.claude/skills/` | `~/.agents/skills/` | `~/.agents/skills/` or `~/.gemini/config/skills/` |

Put rules that every tool must see in the root `AGENTS.md`, since not every tool reads nested ones.

## Claude Code can skip `AGENTS.md`

By default Claude Code reads `AGENTS.md` only when there is no `CLAUDE.md` or `CLAUDE.local.md` in the working folder **or any folder above it**. One `CLAUDE.md` in a parent folder, such as your home directory, is enough to turn it off for every project below. Nothing warns you.

Fix it in one of two ways:

- **Per project:** add a `CLAUDE.md` containing `@AGENTS.md`. This works for everyone who clones the repository.
- **For yourself:** in `/config`, set **Project instructions** to `claude-md-and-agents-md`.

Then run `/context all` and look for the file under **Memory files**.

## Install skills once

`scripts/install.sh` copies skills to `.agents/skills/` and links them into `.claude/skills/`, so there is one copy to maintain. See [Scripts](../scripts/README.md).

Use only the fields in the [shared specification](https://agentskills.io/specification) in a skill you want to use everywhere. Claude Code accepts more, but they may do nothing in other tools.

## Splitting work between tools

- **Give each tool a whole task.** Switching tools halfway through costs a handoff.
- **Use a different vendor to review**, especially for risky changes.
- **Hand over through files:** a pushed branch, a plan and a [handoff](../skills/session-handoff/SKILL.md). One tool can't see another's conversation.
- **Never point two tools at the same working folder at once.** Use worktrees.

## Sources

Checked 2026-12-23.

- Claude Code: [Memory and AGENTS.md](https://code.claude.com/docs/en/memory), [Skills](https://code.claude.com/docs/en/skills)
- Codex: [AGENTS.md](https://learn.chatgpt.com/docs/agent-configuration/agents-md), [Skills](https://learn.chatgpt.com/docs/build-skills)
- Antigravity: [Rules](https://antigravity.google/docs/rules), [Skills](https://antigravity.google/docs/skills)
