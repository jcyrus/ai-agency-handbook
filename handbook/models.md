# Models

Last checked: 2026-12-23

This is the only handbook page that names model versions, so it is the only one to edit when they change. The validation script enforces that and warns when the date above is more than 60 days old.

## Which model for which work

The routing below is this handbook's recommendation. Names, IDs and default settings come from the vendor pages under [Sources](#sources).

| Work | Model | Starting effort |
|---|---|---|
| Everyday coding and knowledge work | Claude Opus 5.6 (`claude-opus-5-6`) | `medium`, the default; `high` for hard problems |
| Long unattended runs, planning across systems | Claude Fable 5.2 (`claude-fable-5-2`) | `high`, the default |
| Read-heavy subagents and comment triage | Claude Sonnet 5.6 (`claude-sonnet-5-6`) | `low` or `medium` |
| Bulk classification or extraction through the API | Claude Haiku 5.5 (`claude-haiku-5-5`) | `medium`, the default |
| Hard work in Codex, independent review | GPT-6.3 Astra (`gpt-6.3-astra`) | Light (`low`) |
| Everyday work in Codex | GPT-6.2 Sol (`gpt-6.2-sol`) | The client's default |
| Antigravity sessions | Orchestrator, its recommended default | The client's default |
| Hardest work in Antigravity | Gemini 4 Carbon (`gemini-4-carbon`) | Test on your own tasks |

## API prices

| Model | Input per million tokens | Output per million tokens |
|---|---|---|
| Claude Fable 5.2 | $8 | $40 |
| Claude Opus 5.6 | $4 | $20 |
| Claude Sonnet 5.6 | $2 | $10 |
| Claude Haiku 5.5 | From $0.10 | From $0.50 |

These are Anthropic's API prices. Subscription plans have their own limits. OpenAI and Google prices are not listed because they were not checked for this edition.

## Change effort before changing model

Effort controls how much a model thinks and how many steps it takes.

1. Start at the default.
2. If the result is shallow or wrong, first check that the prompt and context were good enough.
3. Raise effort one level.
4. Only then move to a stronger model.

Lower it for well-specified, repetitive work. Don't carry a setting over from an older model: the same level name doesn't mean the same amount of thinking. Judge the cost of a finished task, including retries, not the cost of one request.

## Use a second vendor for review

A different model has different blind spots. For risky changes, have one vendor's model write and another's review. See [Review and verification](review-and-verification.md).

## Notes for this edition

- Antigravity's model page lists Claude models only up to version 5.5. Use Claude Code for 5.6.
- GPT-5.6 Sol and Terra left the Codex model picker for most users on 2026-12-02. Codex now moves those threads to newer models.
- `gemini-4-argon` is deprecated, and existing projects route to `gemini-4-carbon`.
- There is no local-model recommendation, because none was tested for this edition.

## How to update this page

1. Open every link under Sources. Vendor pages change without notice, and search results lag behind them.
2. Update names, IDs, defaults and prices. Remove retired models.
3. Read the prompting guide for each new model. If it changes general advice, edit [Prompting](prompting.md) too.
4. Re-run the [evals](../evals/README.md) on the new default model.
5. Change the date at the top and add a line to the [changelog](../CHANGELOG.md).

## Sources

- Anthropic: [Models overview](https://platform.claude.com/docs/en/models/overview), [Prompting Claude Opus 5.6](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6), [Prompting Claude Fable 5.2](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-fable-5-2)
- OpenAI: [Codex models](https://learn.chatgpt.com/docs/models), [Prompt guidance](https://developers.openai.com/api/docs/guides/prompt-guidance)
- Google: [Antigravity models](https://antigravity.google/docs/models), [Gemini models](https://aistudio.google.com/docs/models)
