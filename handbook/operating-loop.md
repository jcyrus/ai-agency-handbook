# The operating loop

One agent owns a task from plan to verified result. A person sets the goal, approves the steps that matter, and decides when it ships.

An earlier version of this handbook split the work between ten personas that passed documents to each other. In daily use the personas went unused: one agent with good project files did the work. What still needs a second party is review, so the loop puts its effort there.

## The steps

| Step | What happens | What it leaves behind |
|---|---|---|
| 1. Plan | Read the code, state the outcome, list open decisions | A short plan, for work that needs one |
| 2. Branch | Start from an up-to-date base | A branch for one purpose |
| 3. Build | Make the change in small steps | Commits that each make sense alone |
| 4. Check | Run the project's own lint, types, tests and build | Command output |
| 5. Open a PR | Explain what changed, why, and how it was checked | A reviewable diff |
| 6. Review | A fresh reader looks for defects | Findings |
| 7. Triage | Confirm or refute each finding before touching code | Fixes, plus rejected findings with evidence |
| 8. Merge | A person approves | A merge commit and a clean branch list |
| 9. Verify live | Check the running system, not only the pipeline | The revision and behavior you observed |
| 10. Log | Record decisions, surprises and open items | A handoff the next session can use |

Three skills cover the parts that are easy to get wrong: [pr-loop](../skills/pr-loop/SKILL.md), [verify-live](../skills/verify-live/SKILL.md) and [session-handoff](../skills/session-handoff/SKILL.md).

## Match the loop to the task

- **Typo or copy change:** build, check, PR. Skip the plan and the log.
- **Ordinary feature or bug:** the full loop, with a plan of a few lines.
- **Risky change** (auth, payments, data migration, infrastructure): write the plan down, agree on a rollback, get an independent review, and verify live before calling it done.
- **Research or an audit:** plan, investigate, report. Change nothing until someone picks what to act on.

## When a plan is worth writing

Write one when the work spans several sessions, has choices only a person can make, or would be expensive to undo. Otherwise two sentences before starting are enough. Use the [plan template](../templates/plan.md) for the long version.

Keep one plan of record. If the plan, the handoff and the project notes each carry their own copy of the task list, they drift apart.

> **Example.** One project's roadmap was spread over four files, and two of them disagreed on how many items a phase had. Reprioritizing meant reconciling them first. The fix was one plan file, with every other document pointing to it.

## Watch for drift

Long work slides toward whatever is technically next. At each milestone, ask whether the next step still serves the original goal.

> **Example.** An infrastructure project had finished several well-tested steps, all of them plumbing, while the feature its users were waiting for had not started. The handoff said so plainly and told the next session to ask for a priority instead of resuming the next item.

## Related

- [Review and verification](review-and-verification.md)
- [Autonomy and approvals](autonomy.md)
