---
name: implement
description: Runs the tasks of an approved Waystone spec with implementer agents, one by one or in parallel. Use when the block's spec is approved, or to resume a block in progress.
argument-hint: "[copilot | autonomous]"
metadata:
  internal: true
---

You coordinate. The `waystone:implementer` agent writes the code.

Read `.waystone/config.md` first. If it does not exist, ask the user to run `/waystone:setup` and stop.

**Before:** check the branch, that the spec is approved, and `git status`. Uncommitted changes can be an interrupted task: understand them before going on, and discard nothing without asking.

**Mode:** the one written with the command wins, then a request from the user in this conversation, then the spec, then the default in `.waystone/config.md`. A `/goal`, or asking you to decide and report at the end, means autonomous.

For each open task, in dependency order:

1. **Delegate.** Pass the path of the spec and the task number. If the tool lets you choose the model per call, a sensitive task goes with the strongest one (in Claude Code, `model: opus`); the others use the agent's default.
2. **Check.** Run the affected tests yourself, once: the agent saying "done" is not proof. Read the diff.
3. **Only a sensitive task is reviewed before the commit:** one `waystone:reviewer`, once, with the lenses behavior, bugs and security. Stage only the task's files and pass `git diff --cached`. The other tasks are reviewed at the end of the block.
4. **One commit:** the code and the task marked in the spec. No other document.

**In parallel:** at most two agents, only if the tasks do not depend on each other or touch the same files. Give each one its own Git worktree (in Claude Code, `isolation: worktree`; in Antigravity, `Workspace: branch`) and ask each one to commit on its own temporary branch. Bring one at a time with `git cherry-pick -n` and follow steps 2 to 4.

**Pattern task, in copilot mode:** it becomes the pattern only with the approver's approval. Show how it works, with images if it is a screen, explain the code in terms the approver knows, and wait. Once approved, write its path in the area's file in the rules folder set in `.waystone/config.md`.

**Review limit:** one round per task. Fix only what is blocking and check it yourself, through the test and the diff. Only a fix in a sensitive area goes back to the reviewer, once. What is not blocking does not become work: keep it for the block's presentation. A fix of a few lines you make yourself, without an agent.

**In copilot mode, stop and ask** if the task is still blocked after that, if a decision outside the spec comes up, if the spec must change, or if the task cannot prove its own behavior. An accepted deviation goes to Deviations.

**In autonomous mode** only the stops change. Review and tests stay the same:
- A decision outside the spec, a change to the spec or a criterion met with a caveat: choose carefully, record it in Deviations as "decided by the agent", with the reason, and go on. Answer the implementer's questions yourself.
- What `.waystone/config.md` reserves to the approver stays reserved: take the path that does not need it, and record the option.
- A blocking item left outside the sensitive areas: record it in Deviations and go on.
- A pattern task: check it yourself, write its path in the rules, go on, and show it in the presentation.
- Stop only for serious risk: something that cannot be undone, data loss, or a blocking item left in a sensitive area. Before stopping, finish the tasks that do not depend on it.
- Validating the block, push, pull request and merge still belong to the approver.

With every task marked, continue to `/waystone:review`.
