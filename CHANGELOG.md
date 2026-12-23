# Changelog

## December 2026

Rebuilt around one agent that owns the task, with review, approvals and live verification.

**Added**

- Eight handbook pages, including one dated page for model choices
- Three skills in the open `SKILL.md` format, with test scenarios
- Two subagents for Claude Code
- Templates for `AGENTS.md`, plans, handoffs and decision records
- An installer that targets your project, and a validation script that runs in CI

**Removed**

- **The ten personas and their workflows.** They went unused in daily work.
- **The Cursor, Aider, OpenCode and Ollama setups.** The maintainer no longer uses them, so they can't be tested.
- **The old installer.** It wrote into the handbook's own folder instead of your project, and its Claude option stacked every persona into one `CLAUDE.md`.
- **The AI-driven development skill.** It allowed untyped code and leftover to-do markers, which the handbook no longer recommends.
- **The Rust TUI skill.** It was converted and tested, but [made no difference](evals/README.md) to the result.
- **The glassmorphism skill and Google Stitch notes.** They described one visual style, not a way of working.

To see the old version, check out commit `c2031b5`:

```bash
git checkout c2031b5
```

## March 2026

Reorganized the repository as a GitBook handbook with ten agent personas.
