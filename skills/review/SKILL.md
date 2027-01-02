---
name: review
description: Checks and reviews a whole Waystone feature, in one round, shows the approver what was done and closes the feature. Use when every task in the spec is marked.
argument-hint: "[something to look at with more attention in this feature]"
metadata:
  internal: true
---

Read `.waystone/config.md` first. If it does not exist, ask the user to run `/waystone:setup` and stop. `docs/` in this skill is the docs folder set there. If it has a `## Paths` section, the project uses the layout from before version 0.4: use the paths it gives until `/waystone:setup` migrates them. If it has a **Block branch** field, it is from before version 0.5, when a feature was called a block: keep its names, `docs/blocks/` and `b<n>-<name>`, until then.

**Mode:** the one the feature was implemented in, written in the spec, unless the user asks for another now. In copilot mode you stop once, in step 7, for the approver to close the feature. In autonomous mode you go to the end without stopping, except for what step 9 lists.

1. **Quick fixes, in one batch.** Fix what is in Pending as `quick fix`, yourself or with one `waystone:implementer` if there are many, without asking. Each one must still be objective and small when you open the code: if it turns out to have a trade-off, it becomes `to decide`. Run the affected tests and make one commit. With nothing pending, skip this.
2. **Check.** Run the full check once, and whatever `.waystone/config.md` lists as not in CI. If it fails, fix it before reviewing.
3. **Review, in one round.** One `waystone:reviewer` with every code lens in the config: behavior, bugs, security, architecture, code and the extra ones that apply. Start others at the same time only for:
   - **`ui`,** if the feature created or changed a screen and the project has that lens. Start the app first and pass what the lens asks for.
   - **A lens marked `own reviewer`** in the config, if it applies to this feature.
   - **Architecture, code and the extra lenses,** if the config sets **Reviewers** to `split`. The first reviewer then keeps behavior, bugs and security.

   Never more than four. The extra lenses that apply are the ones whose condition in the config matches the feature, plus what the spec lists in **Review focus** and what the user asked for with this command. A focus with no file in `.waystone/lenses/` is passed as a sentence saying what to look for.

   Pass the spec, the diff command (`git diff <base branch>...HEAD`, after a `git fetch`), the check result and the sensitive tasks already reviewed, which only need a look at how they fit the rest. With more than one reviewer, tell each one which lenses the others have, so they do not repeat each other. Check that each answer has a result for every lens you passed, and ask that same reviewer for what is missing. When two report the same problem, keep one.
4. **Fix what is blocking and the quick fixes,** after confirming each item in the code. Run the affected tests and commit. You check the fix. Only fixes in a sensitive area go back to the reviewer, once, all of them together. No other fix does. A blocking item you discard appears in the overview, with the reason. If one is left, stop and ask; in autonomous mode, stop only for the serious risk defined in `/waystone:implement`, and open the overview with the rest.
5. **What needs a decision is not fixed here.** Show up to five, from this review and from Pending, each with what it costs, what happens without it and your recommendation. The approver chooses what gets in and what goes to `docs/debts.md`. What you leave out of the five goes to debts. In autonomous mode all of it goes to debts, with your recommendation, and the overview says so.
6. **Try it yourself, in both modes.** Write a short script that goes through what the feature changed. Start the final version of the app with throwaway data, follow the script from the first step to the last, and fix what fails by the rule in step 4: test, commit, and back to the reviewer if it is sensitive. If there is no app to open, use the commands that show the result. This is not optional: it may be the only time someone uses the result before the merge.
7. **Give the overview,** short enough to read in a minute:
   - What was completed, in terms of what the product does now.
   - Only the implementation details worth knowing, such as a decision the agent made alone or a serious problem the review found and was fixed.
   - What is left from this feature: decisions to make, debts and any criterion not proven. With nothing left, say so in one line.

   Leave out test counts, lists of files, quick fixes one by one and the steps to test. In an area the approver knows less, use terms they know.

   **In copilot mode, end with one short question and stop:** can you close the feature, or do they want to validate it first? Say in the same sentence what closing does in this project, such as the merge. They may have followed every step already, so do not insist or ask twice. Only if they choose to validate, start the app, give the address, the test login and the script, with the path to each new screen from the menu, and leave it running until they are done. Fix what they find by the rule in step 4. An answer that only settles a pending decision does not close the feature.

   **In autonomous mode, do not stop.** Go on to step 8 and give this overview at the end, with the result of step 9.
8. **Close the feature:** change the status to done and fill in the Result at the top of the spec, in up to five lines: what exists now, how to use it and what to be careful with. Only what helps the next feature and is not quick to find in the code. If the approver did not test it, do not write that they did. Remove Pending from the spec, and delete from debts what the feature solved. A deviation that also happened in an earlier feature becomes lint or a rule in `docs/rules/`. Commit. If `.waystone/state.md` exists, the project is from before version 0.6: until `/waystone:setup` migrates it, change there the feature and the next step, written as they will be after the merge, in the same commit.
9. **Push, pull request and merge:** do what **Closing a feature does** in `.waystone/config.md`, and nothing beyond it. Merge only with CI green. If CI fails, find the cause: a small fix you make, commit and wait for CI again. A fix that touches a sensitive area or changes behavior is never small: stop and ask. "Hold the merge" counts at any moment.

   **In autonomous mode, do not close, and say why,** if a blocking item or a failing criterion is left, if the full check fails, if the fix for CI is not small, or if there is a serious risk as defined in `/waystone:implement`. Leave the work committed on the feature's branch.

   **A config with `"You can close it" authorizes` instead** is from before version 0.5, when it only counted after the approver said so. In autonomous mode, ask once if it can also count without asking. With a yes, rename the field to **Closing a feature does** and fix the line about push in `AGENTS.md`, in the commit of step 8. With a no, this feature closes as in copilot mode.
10. **Finish:** stop only what you started, and suggest a new session for the next feature.
