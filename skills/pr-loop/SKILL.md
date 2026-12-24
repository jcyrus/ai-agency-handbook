---
name: pr-loop
description: Takes finished work from a branch to a merged, cleaned-up pull request, including stacked PRs and staging-to-main release PRs. Use when the user asks to commit, push, open a PR, open a release PR, merge, sync staging and main, or delete merged branches.
---

# PR loop

Do the steps the user asked for and stop there. "Open a PR" does not include merging it. "Merge it" covers the PR they named, once.

## Before committing

1. Run `git status` and read the diff. Leave out anything this task didn't change. If a file mixes your edits with someone else's, say so and ask.
2. If you are on the default branch, create a branch first.
3. Run the project's own checks. If one fails, report it with its output. Don't skip hooks to get past it.

## Opening the PR

- Check the base branch. Many projects merge features to `staging` and only release PRs to `main`. Look at `AGENTS.md` and recent merged PRs rather than guess.
- In the description, cover what changed and why, how it was checked, and what was not checked. Mention any migration, new setting or manual step.
- After pushing, look at CI. Report a failure instead of leaving it.

## Merging

Merge only when the user has approved this PR. First confirm that:

- required checks pass on the latest commit
- no review thread is waiting for an answer
- no open PR uses this branch as its base

**Stacked PRs:** deleting a base branch can close the PRs built on it. Find them before merging:

```bash
gh pr list --state open --base <branch> --json number,title
```

Point each one at the new base first, then merge and delete:

```bash
gh pr edit <child> --base <new-base>
```

After a squash merge, the child still carries the parent's old commits. Rebase it from the parent's tip as it was before the merge, then compare its changed files with what they were before. An unexpected file or a reversed change means the rebase used the wrong starting point.

## Release PRs (staging to main)

1. Fetch, then list what will ship: `git log --oneline origin/main..origin/staging`.
2. Check the other direction too: `git log --oneline origin/staging..origin/main`. Commits there, such as a hotfix, need to go back to staging. Raise it before releasing.
3. Write release notes grouped by what users will notice. List migrations, settings and rollback steps separately.
4. Merging a release PR usually deploys. Say so when asking for approval.

## Cleaning up

Delete only branches that are fully merged. A squash-merged branch looks unmerged to git, so confirm it through its PR. If the branch has commits that were added after the PR merged, keep it and report them.

## Report

Give the PR link, its state, the check results, and the next decision the user has to make.
