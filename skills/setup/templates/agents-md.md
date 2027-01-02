# <Project>

<One sentence: what it is and for whom.>

Where the project is now: @.waystone/state.md. Read it at the start, unless its content is already here.

## How to work here

- <Approver> decides what to build and where to start. The docs are context, not an execution plan.
- Do not propose a plan or write code before being asked. When a decision is open, ask. The exception is autonomous mode.
- Answer in <language>.

## Workflow

`/waystone:brainstorm` → `/waystone:spec` → `/waystone:implement` → `/waystone:review`. The settings are in `.waystone/config.md`.

- When resuming, check the spec against `git status` and `git log`.
- A small fix, outside the sensitive areas and with no change in agreed behavior, skips brainstorm and spec: own branch, a fix with a test, one `waystone:reviewer` in one round, and <approver>'s approval.
- New branches start from the base branch after a `git fetch`, with `--no-track`. Extra work never starts from a feature that was not closed yet.
- Push, pull request and merge only with <approver>'s approval. The exception is closing a feature in autonomous mode, which does what `.waystone/config.md` allows.

## What to read and write

Read only what the task needs. Each fact lives in one place. Do not update docs the task did not change.

- Before changing <area>: `docs/rules/<area>.md`.
- `.waystone/` is how the agents work. `docs/` is the project.
- Decision for one feature: its spec. For a subject with more features ahead: `docs/topics/`. For the whole project: `docs/decisions.md`. Still undecided: Open, in `docs/decisions.md`.
- Task done: only the mark in the spec, in the same commit as the code.
- Feature opened or closed: `.waystone/state.md`.

## Always

- <rule that must never break>
- Secrets and real customer data never enter Git.
