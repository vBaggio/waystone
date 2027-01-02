---
name: brainstorm
description: Opens a feature, the unit of work in a Waystone project. Talks through the problem and the scope before the spec. Use when the user wants to start a feature or think an idea through.
argument-hint: "[what you want to build]"
metadata:
  internal: true
---

Goal: reach a scope you and the approver understand the same way. No code and no spec here.

Read `.waystone/config.md` first: it has the approver, language, docs folder and Git rules. If it does not exist, ask the user to run `/waystone:setup` and stop. `docs/` in this skill is the docs folder set there. If it has a `## Paths` section, the project uses the layout from before version 0.4: use the paths it gives until `/waystone:setup` migrates them. If it has a **Block branch** field, it is from before version 0.5, when a feature was called a block: keep its names, `docs/blocks/` and `b<n>-<name>`, until then.

**Are the foundations settled?** Look at Readiness in the config and at Open in `docs/decisions.md`:
- **Setup and Direction both have a result with a date:** go on, and do not mention it.
- **One is missing or still a placeholder:** say in one sentence that the setup was not checked, and follow `../setup/guides/readiness.md`, from this skill's folder, for what is missing. If whole parts are missing, such as the code rules or the roadmap, or the layout is the old one, recommend `/waystone:setup`, which covers only the gaps. Do not open the feature before this has a result. The approver can choose to go on with gaps, and that is recorded.
- **An open item must be decided before this feature:** settle it first, as the first questions of the brainstorm, and move it to where the decision belongs.

Questions follow `../setup/guides/asking.md`.

A new session erases the conversation, but not the feature's draft. After a `git fetch`, if a feature branch, local or remote, already has a draft of this feature, switch to it, read it and continue from there. If its Owner is someone else, say so and ask before switching.

If `.waystone/state.md` exists, the project is from before version 0.6: keep it up to date, as its header says, until `/waystone:setup` migrates it.

1. Read only what touches the subject: `docs/product.md`, this feature in `docs/roadmap.md`, the subject's file in `docs/topics/`, and this feature's part of `docs/debts.md`. A closed decision is not reopened without a new reason. The index in `docs/decisions.md` says where each subject was decided. From a related earlier feature, read only the Result, and its Decisions if you will change what it did.
2. Talk: a few questions at a time, each with your recommendation. Whatever the code or the docs can answer, find out instead of asking.
3. Question the size: does this solve the user's problem? Does it have to be in this feature?
4. Record each decision right away: for this feature only, in the draft; for a subject with more features ahead, in `docs/topics/`; for the whole project, in `docs/decisions.md`.

   **Draft:** create it at the first decision or scope choice. Run `git fetch`, create the feature's branch from the base branch with `--no-track`, named by **Feature branch** in the config, and the feature's file, `docs/features/{id}-{name}.md`, with `**Status:** draft`, `**Owner:**` (the name in `git config user.name`, never the email), Goal, Out, Open (what is still undecided) and Decisions. The id follows **Feature id** in the config. With `number`, or with no such field, it is `f<n>`: the number in the roadmap, if the feature is there; otherwise, the next after the highest among the roadmap, the feature files and the branches, local and remote. With a ticket code, ask the approver for it, unless they already gave it, and never make one up; if the feature is in the roadmap, add `**Roadmap:** F<n>` to the file. A config with `f<n>-<name>` as the pattern means `{id}-{name}` with `number`. Update the draft after each answer. Commit it when you pause and before switching branch or worktree, because without a commit it is invisible elsewhere. With **Share drafts** `yes` in the config, commit as soon as the draft exists and push the branch after each commit.
5. Close with a short summary: what is in, what is out and the risks. Once the approver agrees, record it in the draft, change its status to `scoped`, commit, and continue to `/waystone:spec`.
