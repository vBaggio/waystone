# Waystone

Read by the Waystone skills, agents and push guard. Change it with `/waystone:setup <topic>`. Antigravity lists the same commands and agents without the `waystone:` prefix.

## Readiness

- **Setup:** <checked on <date> | accepted with gaps by <approver> on <date>>
- **Direction:** <checked on <date> | accepted with gaps by <approver> on <date> | skipped by <approver> on <date>>

## People and language

- **Approver:** <name>
- **Knows less about:** <area, or none>
- **Conversation and docs:** <language>
- **Code:** <language>

## Mode

- **Default:** <copilot | autonomous>
- **Reserved to the approver in any mode:** new technology or library, product scope, visual direction
- **Parallel agents:** <1 to 5, standard 3>

Up to how many implementers work at the same time, on tasks that do not depend on each other.

## Code rules

- **Rigor:** <strict | guided | free>

`strict`: any rule in `docs/rules/` blocks a review. `guided`: only the structure does (folders, layers, dependencies). `free`: no architecture rule does.

## Sensitive areas

- <area>: <what must never happen>

## Commands

- **Affected tests:** `<command>`
- **Full check:** `<command>`
- **Run the app:** `<command, and how to use throwaway data>`
- **Not in CI, run before the pull request:** <command, or none>

## Git

- **Base branch:** `origin/main`
- **Protected branches:** `main`
- **Feature id:** <number | ticket code from the tool, such as Jira>
- **Feature branch:** `{id}-{name}`; small fix: `fix/{name}`
- **Closing a feature does:** <push | push and pull request | push, pull request and merge with CI green>
- **Share drafts:** <no | yes>

In copilot mode this happens when the approver closes the feature. In autonomous mode it happens without asking.

In **Feature branch**, `{id}` is the feature's id and `{name}` a short name, as in `feature/{id}-{name}`. The feature's file is always `docs/features/{id}-{name}.md`. With `number`, the id is `f1`, `f2` and so on, following the roadmap. With a ticket code, it is the code as the tool writes it, such as `PROJ-123`, and it also goes in commit messages and the pull request title.

With **Share drafts** `yes`, a feature's branch is pushed from its draft on, so others see who is working on it. It never opens a pull request or merges.

## Docs

- **Folder:** `docs/`

The names inside it are fixed, so every skill and agent finds them: `product.md`, `roadmap.md`, `decisions.md`, `debts.md`, `rules/`, `topics/` and `features/`. A file can be a pointer to a doc the project already had.

## Lenses

- **Core:** behavior, bugs, security, <architecture, code>
- **Reviewers:** <one | split>
- **Extra:** <one per line: name, file in `.waystone/lenses/`, when it applies and, if it needs full attention, `own reviewer`; or none>

`one`: a single reviewer does the final review of a feature, with every lens except `ui`. `split`: architecture, code and extras get a second reviewer, which spends more tokens.
