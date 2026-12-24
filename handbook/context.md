# Context

An agent starts each session knowing nothing about your project. What it reads first decides most of the result. The aim is to load the right facts at the right time, not to load everything.

## Where each thing belongs

| If it is… | Put it in | Because |
|---|---|---|
| A fact every session needs: commands, layout, conventions | `AGENTS.md` | It loads every time |
| A procedure used sometimes | A skill | Only its name and description load until it is needed |
| A rule for one part of the code | A nested `AGENTS.md` or a scoped rule | It stays out of unrelated work (support varies by tool, see [Working across tools](multi-tool.md)) |
| Something that must always hold | A hook, a permission rule or CI | Instructions are guidance; these are enforcement |
| A decision and its reasons | A decision record (ADR) | Later sessions can see why, and what replaced it |
| Where the work stands | A plan or handoff | It changes too often for `AGENTS.md` |
| Something the code already shows | Nowhere | The copy will go stale |

## Writing `AGENTS.md`

Start from the [template](../templates/AGENTS.md) and keep it under 200 lines. Claude Code's documentation gives that target and warns that longer files are followed less reliably.

Add a line when:

- the agent makes the same mistake twice
- a review catches something the agent should have known
- you type the same correction in two sessions

Write lines that can be checked. "Run `pnpm test` before committing" works. "Test your changes" doesn't.

Remove a line when the reason for it is gone. Old cautions pile up, and capable models follow them closely, so a stale "never retry" can block ordinary work months later.

## Writing skills

A skill is a folder with a `SKILL.md`. The format is an [open specification](https://agentskills.io/specification) that Claude Code, Codex and Antigravity all read.

- **The description decides whether it gets used.** Say what it does and when to use it, with the words people actually type.
- **Include only what the model doesn't know.** Skip general advice. Keep your procedure, your gotchas and your commands.
- **Keep the body short.** Move detail into files linked directly from `SKILL.md`.
- **Test it.** Run the same task with and without the skill. If the results match, delete it. See [Evals](../evals/README.md).

Install skills where they are used. Every installed skill's description takes up space in every session, and both Codex and Antigravity cap that space. Specialist skills belong in the project that needs them, not in your user folder.

## Decisions

Use the [ADR template](../templates/adr.md) when a choice is costly to reverse or likely to be questioned. When a decision changes, mark the old record as superseded and link the new one. Editing it silently leaves the next agent with two truths and no way to choose.

Separate what is **proposed**, **accepted**, **built** and **live**. Many wrong statements in project notes come from writing one of these as another.

## Long sessions

Start a new session when the task changes. A long history costs more and carries assumptions from the last task. Before you leave unfinished work, write a [handoff](../skills/session-handoff/SKILL.md).

## Sources

Checked 2026-12-23.

- Claude Code, [How Claude remembers your project](https://code.claude.com/docs/en/memory)
- Anthropic, [Skill authoring best practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices)
- [Agent Skills specification](https://agentskills.io/specification)
- OpenAI, [Build skills](https://learn.chatgpt.com/docs/build-skills)
- Google, [Antigravity skills](https://antigravity.google/docs/skills)
