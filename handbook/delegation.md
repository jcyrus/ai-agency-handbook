# Delegation

A subagent starts without your conversation. It has to be briefed, it re-reads what it needs, and you only see its summary. That is a cost, so delegate for a reason.

## Delegate when

- **The output is noisy and you need only the conclusion:** searching a large codebase, reading long logs, sorting through PR comments.
- **You want fresh eyes:** reviewing work the main session wrote.
- **Parts are truly independent:** three unrelated investigations that don't share files.
- **You want tighter limits:** a research agent with no write tools.

## Keep it in the main session when

- the task needs back-and-forth
- the steps depend on each other
- the change is small
- two agents would edit the same files

Avoid standing rules like "always fan out". They fire even when the work doesn't split.

## Write the brief

The subagent knows only what you tell it.

```text
Goal: find every place that formats a price for display.
Context: we're moving to two decimals in all regions. Display only, not stored values.
Limits: read only.
Return: file:line, what it does now, and whether it needs to change. List anything
you weren't sure about separately.
```

Treat the result as a lead, not a fact. Open the lines that matter before you act on them.

## Parallel sessions

You can also run several full sessions at once. Give each one its own task and its own git worktree, so they can't overwrite each other. Before you commit, check that the diff contains only your session's changes.

## Included subagents

Two read-oriented subagents for Claude Code are in this repository:

- [pr-comment-triage](../subagents/pr-comment-triage.md) turns PR comments into a short, checked list of actions.
- [source-researcher](../subagents/source-researcher.md) answers a question from sources and cites each claim.

Codex and Antigravity have their own subagent features. Their file formats are not covered here because they were not confirmed for this edition.

## Sources

Checked 2026-12-23.

- Claude Code, [Subagents](https://code.claude.com/docs/en/sub-agents)
