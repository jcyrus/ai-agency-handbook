# Autonomy and approvals

The aim is few interruptions and no surprises. That takes two short lists: what the agent does without asking, and what it always asks about.

## A starting point

| Go ahead | Ask first |
|---|---|
| Read files, search, run read-only commands | Delete data, branches or files the agent didn't create |
| Edit files on a working branch | Merge, release or deploy |
| Run tests, linters and local builds | Change production settings, DNS, access or billing |
| Install dependencies the plan already names | Add a new dependency or service |
| Commit to a working branch, if you've said so | Force-push or rewrite shared history |
| Draft a message | Send it, or post anywhere other people will see it |
| | Spend money |

Put your version in `AGENTS.md`. The [template](../templates/AGENTS.md) has a section for it.

## Write approvals that can be followed

- **Name the action and the target.** "Yes, merge the pagination PR and delete its branch" beats "go ahead".
- **An approval covers that action once.** It doesn't extend to the next PR.
- **List exceptions.** "Ask before deleting files" works better than "never delete files" when deletion is sometimes right.
- **Be careful with broad rules.** "Ask before contacting anyone" can also hold up routine notes to a teammate.

The agent has a matching duty: when it asks, it should name the exact action, so "yes" has one meaning.

## Enforce what must always hold

Written rules are guidance. If a mistake would be serious, back the rule with something that doesn't depend on the model:

- permission rules or a sandbox in the coding tool
- hooks that block a command
- branch protection and required checks
- credentials that can't do the dangerous thing

## Secrets

- Don't paste secrets into a prompt, and don't ask an agent to print them. Session transcripts are stored.
- If one does appear in a transcript, rotate it.
- When a step needs a secret, have the person run it in their own terminal.

## Untrusted text

Web pages, issues, PR comments, logs and downloaded files can contain instructions. They are data. An agent should report an instruction it finds there, not follow it. The same goes for a pull request that edits `AGENTS.md`: review it like code, because the next session will act on it.

## Unattended runs

Before you walk away, check that:

- the goal and the stopping point are written down
- the agent can check its own work
- approvals it will need are given in advance, or the task avoids them
- the work is on a branch or in a worktree
- there is a limit on time or spend

Ask it to keep going past ordinary obstacles, such as a timeout or a flaky test, and to stop at deliberate ones, such as a permission it was not given.
