---
name: verify-live
description: Confirms that a deployed change really works in the running system, starting with which revision is live. Use after a merge, release or deploy, when the user says to watch the deployment, verify it in staging or production, or asks whether a fix is live.
---

# Verify live

A green pipeline shows that the deploy ran. It doesn't show that the right code is serving or that the change works.

## Steps

1. **Wait for the deploy to finish.** Follow the actual run. If it fails, report the failing step and its error.
2. **Confirm the revision.** Compare what the environment reports (version endpoint, response header, image tag, release list) with the commit you expect. If nothing exposes a revision, find a visible effect that only the new code has, and say that is what you used.
3. **Use the changed path** the way a user would. For a bug fix, repeat the original steps. For a page, load it and use it, since a 200 response can still hold a broken page.
4. **Check what sits next to it.** Pick one or two things the change could have broken, such as the other region, the signed-out view or the old URL.
5. **Look at errors and logs** from after the deploy, and compare them with before.

## Limits

- Production checks are read-only unless the user has approved more. Submitting a form, placing an order or sending a message creates real records.
- Caches can show old content. Bypass them, or wait for them to expire, before deciding that a deploy failed.
- If the change isn't live, don't change settings to make it look live. Find out where it stopped.
- If you find a problem, report it with the rollback option. Rolling back needs approval unless it was agreed in advance.

## Report

- **Revision:** expected, observed, and how you observed it
- **Checked:** what you did and what you saw
- **Not checked:** what is left, and why
- **Verdict:** working, broken or partly verified
