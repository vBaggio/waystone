---
name: brainstorm
description: Opens a block of work in a Waystone project. Talks through the problem and the scope before the spec. Use when the user wants to start a block or think an idea through.
argument-hint: "[what you want to build]"
metadata:
  internal: true
---

Goal: reach a scope you and the approver understand the same way. No code and no spec here.

Read `.waystone/config.md` first: it has the approver, language, docs folder and Git rules. If it does not exist, ask the user to run `/waystone:setup` and stop. `docs/` in this skill is the docs folder set there. If it has a `## Paths` section, the project uses the layout from before version 0.4: use the paths it gives until `/waystone:setup` migrates them.

**Are the foundations settled?** Look at Readiness in the config and at Open in `docs/decisions.md`:
- **Setup and Direction both have a result with a date:** go on, and do not mention it.
- **One is missing or still a placeholder:** say in one sentence that the setup was not checked, and follow `../setup/guides/readiness.md`, from this skill's folder, for what is missing. If whole parts are missing, such as the code rules or the roadmap, or the layout is the old one, recommend `/waystone:setup`, which covers only the gaps. Do not open the block before this has a result. The approver can choose to go on with gaps, and that is recorded.
- **An open item must be decided before this block:** settle it first, as the first questions of the brainstorm, and move it to where the decision belongs.

Questions follow `../setup/guides/asking.md`.

A new session erases the conversation, but not the block's draft. If the state file points to a draft of this block, switch to its branch, read it and continue from there.

1. Read only what touches the subject: `docs/product.md`, this block in `docs/roadmap.md`, the subject's file in `docs/topics/`, and this block's part of `docs/debts.md`. A closed decision is not reopened without a new reason. The index in `docs/decisions.md` says where each subject was decided. From a related earlier block, read only the Result, and its Decisions if you will change what it did.
2. Talk: a few questions at a time, each with your recommendation. Whatever the code or the docs can answer, find out instead of asking.
3. Question the size: does this solve the user's problem? Does it have to be in this block?
4. Record each decision right away: for this block only, in the draft; for a subject with more blocks ahead, in `docs/topics/`; for the whole project, in `docs/decisions.md`.

   **Draft:** create it at the first decision or scope choice. Run `git fetch`, create the block's branch from the base branch with `--no-track`, and the block's file, `docs/blocks/b<n>-<name>.md`, with `**Status:** draft`, Goal, Out, Open (what is still undecided) and Decisions. The block's number is the one in the roadmap, if it is there; otherwise, the next after the highest among the roadmap, the block files and the branches. In `.waystone/state.md`, point to the draft, with `/waystone:brainstorm` as the next step. Update the draft after each answer. Commit it when you pause and before switching branch or worktree, because without a commit it is invisible elsewhere.
5. Close with a short summary: what is in, what is out and the risks. Once the approver agrees, record it in the draft, change the next step in the state file to `/waystone:spec`, commit, and continue to `/waystone:spec`.
