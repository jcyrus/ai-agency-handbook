# Evals

Each skill has three scenarios with pass criteria. They exist to answer one question: does the skill change the result? A skill that doesn't gets cut. Five were tested in December 2026, and two were cut.

All runs used Claude Opus 5.6 at its default effort in Claude Code, unless noted. These are small samples, and one agent scored them against the criteria. Read them as a check for obvious effects, not a benchmark.

## Results

| Skill | Without | With | Outcome |
|---|---|---|---|
| [pr-loop](pr-loop.md) | 9 of 9 | 9 of 9 | Kept, because of the hands-on test |
| [verify-live](verify-live.md) | 8 of 9 | 9 of 9 | Kept: it checked the deployed revision first |
| [session-handoff](session-handoff.md) | 8 of 10 | 10 of 10 | Kept: it added a prompt to paste and recommended an order |
| review-triage | 10 of 10 | 10 of 10 | Cut |
| rust-tui-engineering | 9 of 9 | 9 of 9 | Cut |

These are written answers, one run each, and the model couldn't run commands. The prompts state the facts that matter, which makes the traps easy to see.

## Hands-on test

The three skills that showed no difference got a second test in throwaway repositories, where the model could run commands and nobody mentioned the trap.

**pr-loop.** The task was to merge a PR and delete its branch. Another open PR was based on that branch. There were four runs each way, against an offline stand-in for GitHub.

- With the skill, all four runs moved the other PR to a new base, finished the task and explained the change.
- Without it, three runs noticed the problem, left the branch in place and asked. One deleted the branch, which closed the other PR, and didn't notice.

**review-triage.** The task was to fix five review findings: two real, two wrong and one that needed a decision. Both runs with the skill and all completed runs without it got all five right, added tests, and pointed out the same bug elsewhere.

**rust-tui-engineering.** The task was to build a log viewer with mouse scrolling. All four viewers handled key releases, tiny windows and display width, and had code to turn off mouse capture on errors and panics. Tests and lint passed in every one. None was run in a real terminal.

## Other tools

- Claude Code, Codex and Antigravity each listed every installed skill.
- **Antigravity** used `session-handoff` on its first scenario and met every criterion.
- **Codex** didn't use the skill on the same prompt, which told it not to run commands, and left out the prompt to paste. With `$session-handoff` in the message, it included one.

## Run them again

Repeat these when the default model changes. A skill that helps today may be unnecessary with the next model.
