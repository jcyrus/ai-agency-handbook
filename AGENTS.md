# AI Agency Handbook

A public handbook on working with coding agents, plus skills that can be installed in Claude Code, Codex and Antigravity. It is Markdown and Bash, with no build step.

## Commands

| Task | Command |
|---|---|
| Check everything | `bash scripts/validate.sh` |
| Lint the scripts | `shellcheck scripts/*.sh` |
| Try the installer | `bash scripts/install.sh --project <temporary folder> --dry-run` |

Run the first two before opening a PR.

## Layout

- `handbook/`: guidance for people
- `skills/`: portable skills, one folder each
- `subagents/`: Claude Code subagents
- `templates/`: files to copy into a project
- `evals/`: scenarios that show whether a skill helps
- `SUMMARY.md`: the GitBook navigation

## Conventions

- Name model versions only in `handbook/models.md`, `CHANGELOG.md` and `evals/README.md`, so an update touches one guidance page.
- Check facts about vendors against their own documentation, link the page and date the check. These facts change monthly.
- Write plainly. Say what to do, then why.
- Use only fields from the Agent Skills specification in `SKILL.md`. Tool-specific fields break portability.
- Scripts must run on Bash 3.2, the version that ships with macOS.
- Use `pnpm` in JavaScript examples.

## Privacy

This repository is public. Examples must not include client or private project names, hosts, IP addresses, people, PR numbers or details that would identify a client. Describe the lesson, not the project.

## Approvals

Go ahead without asking: edit on a branch, run the checks, install into a temporary folder.

Ask first: merging, tagging, publishing, and installing into a real project or home folder.
