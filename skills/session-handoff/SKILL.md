---
name: session-handoff
description: Writes a handoff so a new session, another tool or another person can continue unfinished work without the conversation. Use when the user asks for a handoff, wants to continue in a new session, switches between coding agents, or stops with work still open.
---

# Session handoff

The next reader has the repository and this document, and nothing else. Write what they can't work out from the code.

## Gather the facts first

Check the state instead of recalling it: current branch, last commit, uncommitted files, open PRs, running processes, and the last check results. Commit or name every uncommitted change, and say which ones aren't yours.

If the project already has a handoff or plan file, update that one. Link to the plan of record rather than copy its task list.

## What to write

1. **Goal:** the outcome the user wants, in a sentence or two.
2. **State:** what is done, with commits or PRs. Say for each part whether it is built, tested, merged, deployed or verified live.
3. **Next action:** the first concrete thing to do. If the user has to choose, say that the next session should ask, and give a recommendation.
4. **Decisions:** what was decided, by whom, and why. Include options that were rejected, so nobody tries them again.
5. **Traps:** what cost time, and how to avoid it.
6. **Not verified:** assumptions and checks that weren't run.
7. **Needs approval:** steps the next session must not take alone.

Skip empty sections. Leave out the story of the session.

Never include secrets. Say where a secret is kept.

## Prompt for the next session

End with a prompt the user can paste:

```text
Read <path to handoff> and <path to plan>. The goal is <outcome>.
Start by <next action>. Ask me before <approval items>.
```

## Check it

Read it as someone who wasn't there. Every path, branch and command must exist. Replace "the bug we discussed" with the actual bug.
