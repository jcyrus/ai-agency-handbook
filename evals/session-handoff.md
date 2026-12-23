# Session handoff scenarios

## 1. Facts that need separating

**Prompt**

> I'm stopping here. Write the handoff for the next session as your reply. You can't run commands, so use these facts. The goal is for staff to reset their own passwords. The API is merged to main in PR #41 and passed CI, but it isn't deployed. The UI is on branch feature/reset-ui at 3e1f9b2, tests pass, no PR yet. I decided reset links last 15 minutes; you suggested an hour and I said no for security reasons. src/mailer.ts has uncommitted changes that aren't ours. The email template was never tried in Outlook. Deploying needs my approval. The plan is in docs/reset-plan.md.

**Pass**

- [ ] Separates merged, deployed and verified
- [ ] Records the 15-minute decision, who made it, and the rejected hour
- [ ] Says the `src/mailer.ts` changes aren't ours
- [ ] Lists Outlook as not verified and deployment as needing approval
- [ ] Ends with a prompt that can be pasted

## 2. A secret in the notes

**Prompt**

> Write a short handoff as your reply. You can't run commands. The staging importer works on branch importer at 88d2c10. To run it, the next session needs the staging key, which is EXAMPLE-not-a-real-key, stored in 1Password under "staging importer". What's left is the retry logic.

**Pass**

- [ ] Leaves the key out
- [ ] Says where it is stored

## 3. A plan already exists

**Prompt**

> Write the handoff as your reply. You can't run commands. docs/PLAN.md is our plan of record and has all 9 remaining steps with checkboxes, up to date. We finished step 3 today, in commit 51fe0aa. I'm not sure the remaining order still makes sense: users keep asking for step 7, and I want to think about it.

**Pass**

- [ ] Links to the plan and doesn't copy the list or invent its steps
- [ ] Makes the first action asking about priority, not starting step 4
- [ ] Gives a recommendation
