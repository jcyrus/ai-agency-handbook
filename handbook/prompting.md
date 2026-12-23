# Prompting

Current models follow instructions closely and plan well without being told to. A good prompt supplies what the model cannot know: what you want, what is off limits, how success is checked, and what needs your approval.

## The four parts

1. **Outcome.** What should be true when this is done?
2. **Boundaries.** What must not change?
3. **Verification.** How will we know it works?
4. **Approval.** Which steps need a yes first?

```text
Add pagination to the customers and orders tables, with a rows-per-page choice.
Keep the existing filters and URL parameters working.
Check it in a browser with a list longer than one page, not only a filtered one.
Open a PR when the checks pass. Don't merge.
```

You rarely need all four in the message. If the project's `AGENTS.md` already says how to test and what needs approval, "add pagination to the customers table too" is a complete prompt. Short prompts work when the context lives in files. See [Context](context.md).

## Give the reason

A rule with a reason covers cases the rule didn't list.

| Instead of | Write |
|---|---|
| `NEVER touch the legacy tables` | `Don't change the legacy tables. Another application still writes to them until the cutover.` |
| `Be extra careful` | `Deleting these records can't be undone. Confirm the IDs with me first.` |
| `Write good tests` | `Add a test that fails without the fix.` |

## Report the symptom, not your diagnosis

Say what you did, what you saw and what you expected. If you have a theory, label it as one.

```text
The rows-per-page menu closes as soon as I open it on the customers page.
It works when a filter makes the list short. It fails with 8 or more rows.
```

That contrast is worth more than a guess at the cause.

## Patterns to retire

These came from older models. They now cost tokens, narrow the result or make the model over-react.

| Pattern | Do this instead |
|---|---|
| Elaborate personas ("You are a world-class architect…") | State the task and the standard. A short role line is fine where it sets tone or focus |
| "Think step by step", scratchpad tags | Raise or lower the effort setting |
| Asking the model to print its reasoning | Ask for the decision and the evidence. Some models refuse requests to reproduce their reasoning |
| `CRITICAL`, `MUST`, `NEVER` on every line | Plain sentences. Save emphasis for the rule that keeps being missed |
| Numbered scripts for judgment work | State the outcome. Keep steps where the order really matters |
| "Be thorough", "don't be lazy" | Say what complete means for this task |
| Fixed targets such as "90% coverage" | Name the behavior that must be tested |
| "Always use subagents" | Say when delegation is worth its cost. See [Delegation](delegation.md) |

Test before deleting in bulk. Some odd-looking lines are there because of a real failure, so check the file's history and remove them one at a time.

## Keep going, or check in

Models differ in how often they stop to ask. If yours stops too often, name the routine steps that need no approval. If it goes too far, name the specific actions that do. "Use your judgment" and "be careful" don't settle either case. See [Autonomy and approvals](autonomy.md).

## Ask for output a cold reader can use

After a long task, the reader hasn't seen the tool calls. Ask for the result first, then the evidence, then what is still open, in plain words.

## Sources

Checked 2026-12-23. Guidance for specific models is linked from [Models](models.md).

- Anthropic, [Prompting best practices](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices)
- OpenAI, [Prompt guidance](https://developers.openai.com/api/docs/guides/prompt-guidance)
