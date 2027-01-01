---
name: review
description: Checks and reviews a whole Waystone block, in one round, prepares the approver's validation and closes the block. Use when every task in the spec is marked.
metadata:
  internal: true
---

Read `.waystone/config.md` first. If it does not exist, ask the user to run `/waystone:setup` and stop.

1. **Check.** Run the full check once, and whatever `.waystone/config.md` lists as not in CI. If it fails, fix it before reviewing.
2. **Review, in one round.** One `waystone:reviewer` with every code lens: behavior, bugs, security, code and the extra ones that apply. If the block created or changed a screen and the project has a `ui` lens, one more in parallel, only with it: start the app first and pass what the lens asks for. Never more than two. Pass the spec, the diff command (`git diff <base branch>...HEAD`, after a `git fetch`), the check result and the sensitive tasks already reviewed, which only need a look at how they fit the rest.
3. **Fix only what is blocking,** after confirming each item in the code. Run the affected tests and commit. You check the fix. Only a fix in a sensitive area goes back to the reviewer, once. A blocking item you discard appears in the presentation, with the reason. If one is left, stop and ask; in autonomous mode, stop only for the serious risk defined in `/waystone:implement`, and open the presentation with the rest.
4. **What is not blocking is not fixed here.** List up to five in the presentation. The approver chooses what gets in and what goes to debts.
5. **Prepare the validation.** Start the final version of the app with throwaway data that covers everything the block changed. Walk through the script yourself, from the first step to the last, and fix what fails by the rule in step 3: test, commit, and back to the reviewer if it is sensitive. Leave it running until the approver is done. If there is no app to open, prepare the commands that show the result.
6. **Present:** the address, the test login and the script, with the path to each new screen from the menu; the decisions the agent made alone; criteria not proven; what was fixed; what is not blocking; and what the approver has to decide. It fits on one screen. In an area the approver knows less, add a summary of the design in terms they know. **Stop and wait, in any mode.**
7. **With the approval:** change the status to done and fill in the Result at the top of the spec, in up to five lines: what exists now, how to use it and what to be careful with. Only what helps the next block and is not quick to find in the code. In the state file, change the block and the next step, written as they will be after the merge. Delete from debts what the block solved. A deviation that also happened in an earlier block becomes lint or a rule in the rules folder set in `.waystone/config.md`. Commit.
8. **Push, pull request and merge:** do what "you can close it" authorizes in `.waystone/config.md`. If the approver only validated, ask. Merge only with CI green. If CI fails, find the cause: a small fix you make, commit and wait for CI again. A fix that touches a sensitive area or changes behavior is never small: stop and ask. "Hold the merge" counts at any moment.
9. **Finish:** stop only what you started, and suggest a new session for the next block.
