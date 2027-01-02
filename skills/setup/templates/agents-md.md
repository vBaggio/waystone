# <Project>

<One sentence: what it is and for whom.>

## Where the work is

No file records it. Read it from Git at the start (`git branch --show-current`) and from the feature's file. A feature branch follows **Feature branch** in `.waystone/config.md`, and its file is `docs/features/{id}-{name}.md`, with the same id and name.

| Branch and status in the file | Next step |
| --- | --- |
| feature, `draft` | `/waystone:brainstorm` |
| feature, `scoped` | `/waystone:spec` |
| feature, `waiting for approval` | <approver> approves the spec |
| feature, `approved`, with open tasks | `/waystone:implement` |
| feature, `approved`, every task marked | `/waystone:review` |
| feature, `done` and not merged | push, pull request or merge, as in the config |
| `docs/kickoff` | `/waystone:kickoff` |
| `chore/waystone-setup` | `/waystone:setup` |
| `fix/<name>` | a small fix |
| base branch | no feature here: the next one comes from `docs/roadmap.md`, leaving out those that already have a branch |

Open features and who has each: `git fetch`, then read `Owner` and `Status` with `git show <branch>:docs/features/<file>` for every feature branch, local and remote, not merged into the base branch. Do not keep this list in a file.

## How to work here

- <Approver> decides what to build and where to start. The docs are context, not an execution plan.
- Do not propose a plan or write code before being asked. When a decision is open, ask. The exception is autonomous mode.
- Answer in <language>.

## Workflow

`/waystone:brainstorm` → `/waystone:spec` → `/waystone:implement` → `/waystone:review`. The settings are in `.waystone/config.md`.

- When resuming, check the spec against `git status` and `git log`.
- A small fix, outside the sensitive areas and with no change in agreed behavior, skips brainstorm and spec: own branch, a fix with a test, one `waystone:reviewer` in one round, and <approver>'s approval.
- When **Feature id** in the config is a ticket code, put it in commit messages and the pull request title.
- New branches start from the base branch after a `git fetch`, with `--no-track`. Extra work never starts from a feature that was not closed yet.
- Push, pull request and merge only with <approver>'s approval. The exception is closing a feature in autonomous mode, which does what `.waystone/config.md` allows. With **Share drafts** set to `yes` there, also push the feature's branch, without asking, after committing a change of status.

## What to read and write

Read only what the task needs. Each fact lives in one place. Do not update docs the task did not change.

- Before changing <area>: `docs/rules/<area>.md`.
- `.waystone/` is how the agents work. `docs/` is the project.
- Decision for one feature: its spec. For a subject with more features ahead: `docs/topics/`. For the whole project: `docs/decisions.md`. Still undecided: Open, in `docs/decisions.md`.
- Task done: only the mark in the spec, in the same commit as the code.
- Feature opened, scoped, approved or closed: the status in its file.

## Always

- <rule that must never break>
- Secrets and real customer data never enter Git.
