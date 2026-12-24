# AI Agency Handbook

A practical guide to getting reliable work from coding agents, with skills you can install in Claude Code, Codex and Antigravity.

It is based on daily use across real projects. The short version: let one agent own the task, keep project knowledge in files, and spend human attention on review, approvals and proof that the change works.

## Start here

1. Read [The operating loop](handbook/operating-loop.md).
2. Copy the [`AGENTS.md` template](templates/AGENTS.md) into your project and fill it in.
3. Install the skills:

   ```bash
   git clone https://github.com/jcyrus/ai-agency-handbook.git
   cd ai-agency-handbook
   bash scripts/install.sh --project ../my-app --dry-run
   bash scripts/install.sh --project ../my-app
   ```

4. If you use Claude Code, check that it [actually reads your `AGENTS.md`](handbook/multi-tool.md#claude-code-can-skip-agentsmd).

## Handbook

| Page | Answers |
|---|---|
| [The operating loop](handbook/operating-loop.md) | How does work go from idea to verified result? |
| [Prompting](handbook/prompting.md) | What should a prompt contain, and what should go? |
| [Context](handbook/context.md) | What belongs in `AGENTS.md`, a skill, a hook or a decision record? |
| [Models](handbook/models.md) | Which model and effort level for which work? |
| [Review and verification](handbook/review-and-verification.md) | How do we know it's right, and that it's live? |
| [Delegation](handbook/delegation.md) | When is a subagent worth it? |
| [Autonomy and approvals](handbook/autonomy.md) | What may the agent do alone? |
| [Working across tools](handbook/multi-tool.md) | How do three tools share one project? |

## Skills

| Skill | Use it to |
|---|---|
| [pr-loop](skills/pr-loop/SKILL.md) | Take a branch to a merged, cleaned-up PR |
| [verify-live](skills/verify-live/SKILL.md) | Prove that a deployed change works |
| [session-handoff](skills/session-handoff/SKILL.md) | Continue work in a new session or another tool |

There are also two [subagents for Claude Code](handbook/delegation.md#included-subagents), and [evals](evals/README.md) that show how the skills were tested, including two that were cut.

## Coming from the earlier version?

The ten personas, their workflows and the Cursor, Aider and OpenCode setups were removed in December 2026. The [changelog](CHANGELOG.md) explains why and how to get them back.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Licensed under [MIT](https://github.com/jcyrus/ai-agency-handbook/blob/main/LICENSE).
