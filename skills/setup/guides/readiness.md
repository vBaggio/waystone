# Readiness check

Makes sure the foundations are settled before the first feature. It runs once, and the result stays in `.waystone/config.md`, so the next features do not pay for it again.

1. Call one `waystone:checker` agent and say what to check: the setup, the direction, or both. It did not write these files, so it sees what you assume.
2. Confirm each gap in the file. Fix yourself what was only forgotten and the user had already decided.
3. Show the rest in one short list, the most important first, and settle it with the user, following `asking.md`. For each gap they decide now, or leave it open with a deadline. Leaving open is fine; vague is not.
4. Write decisions where they belong, and what stays open in `docs/decisions.md`, under Open, with the feature it must be decided before.
5. Fill in Readiness in `.waystone/config.md` and commit it with the rest (in the brainstorm, on the feature's branch, as its first commit):
   - `checked on <date>`: nothing vague is left. Open items with a deadline do not prevent this.
   - `accepted with gaps by <approver> on <date>`: the user chose to go on. The gaps go to Open too.
   - `skipped by <approver> on <date>`: for a direction they preferred not to settle.

Do not call the agent again after the fixes: check them yourself. Never write a result for a check that did not run or a choice the user did not make.
