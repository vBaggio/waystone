<p align="center"><img src="assets/banner.png" alt="Waystone: spec-driven development that travels light"></p>

<p align="center">English | <a href="README.pt-BR.md">Português</a></p>

Waystone is a lightweight, spec-driven workflow for Claude Code, made for software engineers building their own products, alone or in a small team. You agree on a short spec, the agent builds it, and you approve the result. The stack, conventions and review rules are yours to set.

It works from the first MVP through the growth that follows. Decisions and progress live in the repo, so a new session picks up where the last one stopped. If your project needs sign-off from several departments, a heavier process will serve you better.

## Install

```
/plugin marketplace add vBaggio/waystone
/plugin install waystone@waystone
```

You need Git and, for the push guard, `jq`.

## Where to start

**New project:** run `/waystone:chart`, then `/waystone:setup`. The chart talks through the direction, the MVP scope, the architecture and a short roadmap, and writes them down as you decide. For decisions that are expensive to undo, it calls a council: two or three agents that give independent opinions from different points of view. You see where they disagree, and you decide.

**Project with code:** run `/waystone:setup`. It learns the stack and the conventions from the repo.

Then open the first block with `/waystone:brainstorm`.

## How a block works

Work is split into blocks small enough to specify on one page.

| Command | What happens | You |
| --- | --- | --- |
| `/waystone:brainstorm` | Talks through problem and scope, and saves each decision in a draft | decide |
| `/waystone:spec` | Writes one page: criteria with proof, and up to five tasks | approve |
| `/waystone:implement` | Agents build each task with tests, one commit per task | answer questions, or let it run |
| `/waystone:review` | Runs the checks, reviews once, and starts the app with a script to follow | validate and close |

Small fixes skip the first two steps.

## Setup

`/waystone:setup` offers two paths. The standard one uses choices taken from a real product built by one engineer, and asks only what it cannot guess, such as who approves and which areas are sensitive. The custom one goes through every choice with you.

Both write the project's own rules:

- `.claude/waystone.md`: who approves, sensitive areas, commands, Git rules and paths
- `.claude/rules/`: the code conventions you confirmed
- `.claude/lenses/`: extra review lenses, such as React or UI
- `CLAUDE.md` and a few short docs: state, decisions and debts

Run it again to change one topic, for example `/waystone:setup add an accessibility lens`.

## Copilot or autonomous

In copilot mode, the agent stops at open decisions and at the first module or screen of each kind. In autonomous mode, it decides, records each choice in the spec and brings everything at the end. Set the default in the setup and change it per block with `/waystone:implement autonomous`.

These stay fixed in both modes:

- You approve the spec and validate the result.
- Tasks in sensitive areas are reviewed before the commit.
- Review is one round and fixes only what is blocking.
- The agent stops before anything that cannot be undone.

## Push guard

In projects with `.claude/waystone.md`, a hook stops the agent from pushing straight to `main` or any other protected branch. It catches accidents. For real protection, turn on branch protection on your Git host.

## License

[MIT](LICENSE)
