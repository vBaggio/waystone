<p align="center"><img src="assets/banner.png" alt="Waystone: spec-driven development that travels light"></p>

<p align="center">
  <a href="https://code.claude.com/docs/en/plugins"><img alt="Claude Code plugin" src="https://img.shields.io/badge/Claude_Code-plugin-1fa0a0?style=flat-square"></a>
  <a href="https://antigravity.google/docs/plugins"><img alt="Antigravity plugin" src="https://img.shields.io/badge/Antigravity-plugin-3f7fd0?style=flat-square"></a>
  <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-5b4a86?style=flat-square"></a>
</p>

<p align="center">en | <a href="README.pt-BR.md">pt-br</a></p>

**The lightweight, flexible alternative to traditional spec-driven development (SDD) frameworks.**

Waystone is a plugin for solo devs and small teams who are building an MVP, getting a startup off the ground or growing a product.

It keeps the best of SDD without the weight that usually comes with it. You decide what to build, approve a one-page spec before any code is written and choose how closely to follow the work. The agent builds and tests, and another one does the review.

[Why use it](#why-use-it) · [Quick start](#quick-start) · [How it works](#how-it-works) · [Commands](#commands) · [Review](#review) · [What goes into your repo](#what-goes-into-your-repo)

## Why use it

Many SDD frameworks are designed for larger projects, or for people who would rather leave the technical decisions to the agent. On a product that is still finding its scale, they tend to be heavy. You ask for a simple feature, and the agent starts several subagents, writes a pile of Markdown files and spends a good part of your tokens before it gets to the code.

Waystone keeps only the steps that help at this stage, and you set up the rest your way.

- **You stay in control.** The stack, the architecture and how much the agent decides alone are up to you. Even on its own, it does not adopt a new technology or change the product scope without your approval.
- **Context stays small.** The spec fits on one page, and each agent reads only what its task needs.
- **Nothing gets lost between sessions.** Decisions and progress live in the repo, so you can run `/clear` or switch tools and keep going.

## Quick start

Install it from your terminal. The command finds Claude Code and Antigravity on your machine, and you can run it again to update.

```bash
npx vbaggio/waystone
```

Open your tool in the project's folder, new or existing, and run the setup.

```text
/waystone:setup
```

Get the result into your main branch, because features start from there. Then open the first one.

```text
/waystone:brainstorm <what you want to build>
```

At the end of each step, the agent tells you the next command. Antigravity shows the commands without the prefix, so `/waystone:spec` is `/spec`. Support for it is still experimental.

<details>
<summary>Install without npx</summary>

**Claude Code**

In a session:

```text
/plugin marketplace add vbaggio/waystone
/plugin install waystone@waystone
```

Or in your terminal:

```bash
claude plugin marketplace add vbaggio/waystone
claude plugin install waystone@waystone
```

**Antigravity**

With the [Antigravity CLI](https://antigravity.google/docs/cli/install):

```bash
agy plugin install https://github.com/vbaggio/waystone
```

</details>

## See it in action

A shortened example, from a booking app.

```text
You:      /waystone:brainstorm I want customers to be able to cancel a booking

Waystone: How late can they cancel? I suggest up to 24 hours before, so
          someone else has time to take the slot.

You:      Sounds good. Refunds can wait.

Waystone: Got it, I saved both decisions. Shall we write the spec?

You:      /waystone:spec

Waystone: The spec has 4 criteria and 2 tasks. I added a case we had not
          talked about. If the booking is already canceled, the app says so
          and does not cancel it again. Do you approve?

You:      Approved.

You:      /waystone:implement

Waystone: Both tasks are done and the tests pass. The review found a time zone
          bug, which I fixed. I tried the cancellation in the app and it works.
          Nothing is left open. Can I close the feature, or do you want to
          validate it first?

You:      You can close it.
```

## How it works

`setup` runs once per project. After that, the work is divided into features, such as a screen, an integration or a technical improvement. Each one has its own branch and a spec with up to five tasks, and goes through four steps:

| Step | What the agent does | What you do |
| --- | --- | --- |
| 1. `brainstorm` | asks, researches and recommends | decide what is in and what is out |
| 2. `spec` | writes the one-page spec | approve it or ask for changes |
| 3. `implement` | writes the code and the tests | answer questions that come up |
| 4. `review` | checks, fixes and shows what was done | close the feature or validate it first |

This is copilot mode, the default. In autonomous mode, the agent does the last two steps without stopping and shows you everything at the end.

Each feature has a single file. It starts as a draft, becomes the spec and ends with a summary for whoever works on the next one.

Small fixes do not need a spec. Ask for the fix, and the agent creates a branch, fixes it, tests it, gets it reviewed and asks for your approval.

### Working with others

No file records where the work is. The agent reads it from the branch and the status in the feature's file, so two people on two features do not overwrite each other. Each file names its owner, and you can ask the agent which features are open and who has them. Others only see a feature after its branch is pushed: turn on **Share drafts** in the setup to push it from the draft on.

### Branch names

Features are numbered `f1`, `f2` and so on, as in the branch `f1-login`. If you use Jira or another tool, choose its ticket code in the setup, as in `PROJ-123-login`, or set a pattern of your own, such as `feature/{id}-{name}`. The agent asks for the code when it opens a feature, and puts it in commits and pull requests. It does not connect to the tool.

## Commands

### `/waystone:setup`

Reads the project, asks about what it could not find and writes the config, after you approve the list of files. It also checks the docs of your stack and recommends an architecture, with folders, layers and file names. You can accept it, adjust it or point to a repo you like.

At the end, a separate agent looks for anything left undefined, and you settle it right away or leave it open with a deadline.

Use `/waystone:setup custom` to go through every option, or say what you want to change, as in `/waystone:setup add an accessibility lens`. If your project was set up before version 0.6, run the setup again to migrate the files.

### `/waystone:kickoff`

Defines who the product is for, what goes into the MVP, the main technical decisions and the next features. The setup calls it when these are not clear, and you can run it again if the direction changes.

If the project already has docs, it checks them against the code and shows what is out of date or in conflict. What is already good can stay where it is. For decisions that are hard to undo, it consults a council, where two or three agents give separate opinions, and you decide.

### `/waystone:brainstorm`

Opens a feature and talks through the problem and the scope with you, a few questions at a time and always with a recommendation. Decisions are saved during the conversation, so you can stop and continue later.

### `/waystone:spec`

Writes the spec with the goal, the acceptance criteria and the tasks. Each criterion says how it will be proven. No code is written before you approve it.

### `/waystone:implement`

An agent builds each task with tests, and the main session checks the work and makes one commit per task. Independent tasks, such as backend and frontend, run in parallel with up to 3 agents, and you can raise that limit to 5.

In copilot mode, the default, the agent stops and asks when it meets a decision the spec did not settle. With `/waystone:implement autonomous`, it decides, writes it down, closes the feature without stopping and shows you everything at the end. In both modes, you still approve the spec.

### `/waystone:review`

Runs every check, reviews the whole feature, tries the result and gives you an overview of what was done and what is left to decide. In copilot mode, it asks if it can close the feature or if you want to validate it first. In autonomous mode, it closes the feature by itself, and stops only if something serious is left. Closing does the push, the pull request or the merge, depending on what you allowed in the setup.

## Review

The reviewer is an agent that did not write the code. It looks at behavior, bugs, security, architecture and code quality. There are ready-made lenses for React and UI, and you can create one for what matters in your project, as in `/waystone:setup add a performance lens`. To give extra attention to something in a single feature, say it in the spec or in the command, as in `/waystone:review look closely at the import speed`.

Tasks in sensitive areas, such as login and payments, get one more review before the commit.

Anything blocking is fixed right away. Small, objective problems are fixed together at the end of the feature. Anything with a cost or a trade-off comes to you, with a recommendation. In autonomous mode, it is written down in `docs/debts.md`. There is only one round. Only fixes in sensitive areas go back to the reviewer, once.

In the setup you also choose the rigor, which is how much the review enforces the architecture you approved.

| Rigor | What blocks | When to use it |
| --- | --- | --- |
| `strict` | any architecture rule | the product will grow, or you already have a defined standard |
| `guided` | folders, layers and dependencies | most projects |
| `free` | no architecture rule | prototypes and experiments |

## What goes into your repo

```text
.waystone/         how the agents work
  config.md        mode, rigor, sensitive areas, commands and Git rules
  lenses/          extra review lenses
docs/              what belongs to the project
  product.md       who it is for and what goes into the MVP
  roadmap.md       the next features
  decisions.md     what was decided and what is still open
  debts.md         what was left for later
  rules/           code architecture and conventions
  topics/          decisions about subjects that span several features
  features/        one file per feature
AGENTS.md          short instructions, read by both tools
CLAUDE.md          imports AGENTS.md
```

It is all Markdown, and you can edit it by hand. The plugin's prompts are in English, but conversations and docs follow the language you choose.

## Requirements

You need [Claude Code](https://code.claude.com/docs/en/overview) or [Antigravity](https://antigravity.google), and [Git](https://git-scm.com). `npx` comes with [Node.js](https://nodejs.org) 18 or later.

<details>
<summary>Optional tools</summary>

[jq](https://jqlang.org) turns on a guard that stops the agent from pushing straight to `main` and other protected branches. It prevents accidents, but does not replace branch protection on GitHub or GitLab.

The [GitHub CLI](https://cli.github.com) lets the agent open and merge pull requests.

</details>

<details>
<summary>Update or uninstall</summary>

To update, run `npx vbaggio/waystone` again. To uninstall, use your tool's command. The files in your repo are kept.

```bash
claude plugin uninstall waystone@waystone
agy plugin uninstall waystone
```

</details>

## Feedback

Found a problem or have an idea? [Open an issue](https://github.com/vbaggio/waystone/issues).

## License

[MIT](LICENSE)
