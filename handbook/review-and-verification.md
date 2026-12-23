# Review and verification

Agents write code faster than people can read it. Review and verification are where quality comes from, so spend attention there.

## Get a fresh reader

The session that wrote the code shares its own assumptions. Use a reader that doesn't:

- **Default:** a code review run on the PR, in a new session or a review command.
- **Risky changes:** a model from a different vendor, plus a person.
- **Small changes:** the project's checks and a read of the diff.

Tell the reviewer what the change is for and what to look for. Ask for a concrete failure for each finding: which input, which state, what goes wrong.

## Triage before fixing

Review output is a list of claims. Some are wrong, and "fixing" a wrong one can add a bug. For each finding:

1. **Check it against the current code.** Reproduce it, trace it, or write a failing test.
2. **Classify it:** confirmed, refuted, or a decision for a person.
3. **Fix what is confirmed**, and only that.
4. **Report what was refuted, with the evidence**, so nobody raises it again.

> **Example.** A review reported that saving text through an older database encoding would corrupt accented characters. A test showed the bytes surviving the round trip unchanged. The code stayed as it was, and the test stayed too, so the behavior is now protected.

In [our tests](../evals/README.md), a current model asked to "fix all the findings" already worked this way without a skill. Older or smaller models may need to be told.

## After the fixes

Run the checks again, then review again if the fixes were substantial. Stop when a round brings no confirmed defects. More rounds after that mostly produce style opinions.

## Say which kind of done

These are five different claims. Report the ones you can support.

| Claim | Evidence |
|---|---|
| Built | The change exists on a named branch or commit |
| Tested | The commands you ran and their results |
| Merged | The merge commit |
| Deployed | The revision the environment reports |
| Verified live | What you did in the running system and what you saw |

Say what you did not check. "Tests pass; not tried on a real device" is useful. "Should work" is not.

> **Example.** Several infrastructure steps had passed every automated check, and none had run on the physical machine. The handoff said "CI-verified only", so the next session began by proving them on the hardware.

## Check the revision first

A common false alarm, and a common real outage, is testing or configuring a version that isn't deployed yet. Confirm which revision is live before you change a flag, test a fix or report a bug.

For instance, turning on a setting before the code behind it is released can show users a half-working page. Comparing the live revision with the main branch first takes a minute.

The [verify-live](../skills/verify-live/SKILL.md) skill covers this step.

## Tests that earn their place

- A bug fix comes with a test that fails without it.
- Test behavior people depend on, not the shape of the implementation.
- Don't weaken a test to make it pass. If the test is wrong, say why in the PR.
