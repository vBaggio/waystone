---
name: implement
description: Runs the tasks of an approved Waystone spec with implementer agents, one by one or in parallel. Use when the feature's spec is approved, or to resume a feature in progress.
argument-hint: "[copilot | autonomous]"
metadata:
  internal: true
---

You coordinate. The `waystone:implementer` agent writes the code.

Read `.waystone/config.md` first. If it does not exist, ask the user to run `/waystone:setup` and stop. `docs/` in this skill is the docs folder set there. If it has a `## Paths` section, the project uses the layout from before version 0.4: use the paths it gives until `/waystone:setup` migrates them. If it has a **Block branch** field, it is from before version 0.5, when a feature was called a block: keep its names, `docs/blocks/` and `b<n>-<name>`, until then.

**Before:** check the branch, that the spec is approved, and `git status`. Uncommitted changes can be an interrupted task: understand them before going on, and discard nothing without asking.

**Mode:** the one written with the command wins, then a request from the user in this conversation, then the spec, then the default in `.waystone/config.md`. A `/goal`, or asking you to decide and report at the end, means autonomous. If it is not the one in the spec, change it there, because `/waystone:review` follows it.

For each open task, in dependency order:

1. **Delegate.** Pass the path of the spec and the task number. If the tool lets you choose the model per call, a sensitive task goes with the strongest one (in Claude Code, `model: opus`); the others use the agent's default.
2. **Check.** Run the affected tests yourself, once: the agent saying "done" is not proof. Read the diff, and compare new files with the structure in `docs/rules/`: in the wrong place, they get copied by the next task.
3. **Only a sensitive task is reviewed before the commit:** one `waystone:reviewer`, once, with the lenses behavior, bugs and security. Stage only the task's files and pass `git diff --cached`. The other tasks are reviewed at the end of the feature.
4. **One commit:** the code, with the task marked and Pending updated in the spec. No other document.

**In parallel:** look at the open tasks before starting. When two or more are ready, do not depend on each other and do not touch the same files, such as the backend and the frontend of a feature with the contract already settled in the spec, run them at the same time, one `waystone:implementer` for each, up to **Parallel agents** in `.waystone/config.md` (3 if it is not set, never more than 5). Say in one line which ones go together. What stays alone:
- A pattern task, because the next ones copy it.
- Tasks that change the same migration, contract, dependency file or shared resource, such as one test database or port.
- A small task that costs more to split than to do.

Give each agent its own Git worktree (in Claude Code, `isolation: worktree`; in Antigravity, `Workspace: branch`) and ask each one to commit on its own temporary branch. Bring one at a time with `git cherry-pick -n` and follow steps 2 to 4, so each task is still checked and becomes one commit. After the last one, run the affected tests of all of them together. If two conflict, solve it yourself when it is mechanical; otherwise redo the second one on top of the first. Remove the worktrees and temporary branches you created.

**Pattern task, in copilot mode:** it becomes the pattern only with the approver's approval. Show how it works, with images if it is a screen, explain the code in terms the approver knows, and wait. Once approved, write its path in the area's file in `docs/rules/`, under Pattern code.

**Review limit:** one round per task. Fix only what is blocking and check it yourself, through the test and the diff. Only a fix in a sensitive area goes back to the reviewer, once. What is not blocking does not stop the task: write it in Pending, in the spec, one line each, as `quick fix` or `to decide`, in the task's commit. `/waystone:review` deals with all of it at once. Something you notice yourself while checking goes there too. A fix of a few lines you make yourself, without an agent.

**In copilot mode, stop and ask** if the task is still blocked after that, if a decision outside the spec comes up, if the spec must change, or if the task cannot prove its own behavior. An accepted deviation goes to Deviations.

**In autonomous mode** only the stops change. Review and tests stay the same:
- A decision outside the spec, a change to the spec or a criterion met with a caveat: choose carefully, record it in Deviations as "decided by the agent", with the reason, and go on. Answer the implementer's questions yourself.
- What `.waystone/config.md` reserves to the approver stays reserved: take the path that does not need it, and record the option.
- A blocking item left outside the sensitive areas: record it in Deviations and go on.
- A pattern task: check it yourself, write its path in the rules, go on, and show it in the overview.
- Stop only for serious risk: something that cannot be undone, data loss, or a blocking item left in a sensitive area. Before stopping, finish the tasks that do not depend on it.
- `/waystone:review` closes the feature without asking, and does only what **Closing a feature does** allows in `.waystone/config.md`.

With every task marked, continue to `/waystone:review`.
