# Contributing

Corrections, clearer wording, better examples and tested skills are welcome. For a large change, open an issue first.

## Make a change

1. Fork the repository and create a branch.
2. Make the change. Keep each pull request to one topic.
3. Run the checks:

   ```bash
   bash scripts/validate.sh
   shellcheck scripts/*.sh
   ```

4. Open a pull request. Say what changed, why, and how you checked it.

Use [Conventional Commits](https://www.conventionalcommits.org/) for commit messages, such as `docs: explain worktrees` or `fix: handle spaces in paths`.

## Edit a handbook page

- Say what to do first, then why.
- Use plain words and short sentences.
- Back claims about a vendor's product with a link to its own documentation, and date the check.
- Name model versions only in `handbook/models.md`.
- Add new pages to `SUMMARY.md`.

## Add a skill

A skill belongs here if it is useful across projects and changes what the agent does.

1. Create `skills/<name>/SKILL.md` in the [Agent Skills format](https://agentskills.io/specification). The folder name must match `name`.
2. Write a description that says what the skill does and when to use it.
3. Use only the shared fields, so that it works in every supported tool.
4. Add three scenarios in `evals/<name>.md`, with at least one trap the skill should catch.
5. Run them with and without the skill, and record the results in `evals/README.md`. If the skill makes no difference, don't submit it.
6. Add the skill and its scenarios to `SUMMARY.md` and the README.

## Update the models page

Follow the steps at the end of [Models](handbook/models.md#how-to-update-this-page).

## Privacy

Don't include client names, private project names, hosts, credentials, personal details or anything that would identify them. Describe the lesson, not the project.

## Conduct

Be respectful, assume good intent and argue about the work, not the person. Maintainers may remove comments or contributions that don't meet that standard.

## License

Contributions are licensed under the project's [MIT license](https://github.com/jcyrus/ai-agency-handbook/blob/main/LICENSE).
