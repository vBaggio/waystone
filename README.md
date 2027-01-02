<p align="center"><img src="assets/banner.png" alt="Waystone: spec-driven development that travels light"></p>

<p align="center">
  <a href="https://code.claude.com/docs/en/plugins"><img alt="Claude Code plugin" src="https://img.shields.io/badge/Claude_Code-plugin-1fa0a0?style=flat-square"></a>
  <a href="https://antigravity.google/docs/plugins"><img alt="Antigravity plugin" src="https://img.shields.io/badge/Antigravity-plugin-3f7fd0?style=flat-square"></a>
  <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-5b4a86?style=flat-square"></a>
</p>

<p align="center">en | <a href="README.pt-BR.md">pt-br</a></p>

**The lightweight, flexible alternative to traditional spec-driven development (SDD) frameworks.**

Waystone is for devs, solo or in small teams, who want to build an MVP or scale a small project with Claude Code or Antigravity. It takes the best of SDD, which is defining what to build before writing any code, and leaves out the ceremony of the big frameworks.

You approve a one-page spec, one agent builds and tests it, another reviews it, and you validate the result.

## Why Waystone?

Ever tried an SDD framework and watched your agent spin up a dozen subagents, fill the repo with Markdown files and burn through your tokens before the first line of code? Waystone was made to solve that in smaller projects.

- Nothing gets built without your approval, and a block only closes after you validate the result.
- Each block has a single file, with a one-page spec and up to five tasks.
- Specs are short and each agent reads only what its task needs, which helps save tokens and context.
- Decisions and progress live in the repo. You can run `/clear`, change machines or move from one tool to the other and keep working.
- The stack, the code architecture and how much the agent decides alone are up to you.

If your project needs sign-off from several departments, a heavier process will serve you better.

[Quick start](#quick-start) · [How it works](#how-it-works) · [Commands](#commands) · [Review](#review) · [What goes into your repo](#what-goes-into-your-repo) · [Requirements](#requirements)

## See it in action

A shortened example, from a library that splits bills between friends.

```text
You:      /waystone:brainstorm split a bill by weight
Waystone: Who gets the leftover cents? I suggest the largest remainders,
          with ties going to whoever comes first.
You:      Agreed. Percentages stay out.
Waystone: Saved in docs/blocks/b1-split-by-weight.md. Ready for the spec.

You:      /waystone:spec
Waystone: 9 criteria, each with its proof. 1 task, sensitive because it handles money.
          I added one thing: totals above the safe integer limit are rejected.
          Do you approve?
You:      Approved.

You:      /waystone:implement autonomous
Waystone: Task 1 built and tested. A separate reviewer approved it before the commit.

Waystone: B1 is ready for you to validate. 9 of 9 tests pass.
          Here is what to run and what you should see.
You:      You can close it.
```

## Quick start

Install it from your terminal. The command finds Claude Code and Antigravity on your machine, and you can run it again to update.

```bash
npx vbaggio/waystone
```

Open your tool in the project's folder, new or existing, and run the setup.

```text
/waystone:setup
```

Get the result into your main branch, because blocks start from there. Then open the first one.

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

## How it works

```text
once per project     setup  (calls kickoff if the direction is not clear)

for each block       brainstorm  →  spec  →  implement  →  review
you                  decide         approve                 validate and close
```

A block is a piece of work with its own branch, such as a screen or an integration. Its file starts as a draft, becomes the spec and ends with a summary for whoever works on the next one.

Small fixes do not need a spec. Ask for the fix, and the agent creates a branch, fixes it, tests it and gets it reviewed.

## Commands

### `/waystone:setup`

Reads the project, asks only about what it could not find and writes the config. It also checks the docs of your stack and recommends an architecture, with folders, layers and file names. You can accept it, adjust it or point to a repo you like.

At the end, a separate agent looks for anything left undefined, and you settle it right away or leave it open with a deadline.

Use `/waystone:setup custom` to go through every option, or say what you want to change, as in `/waystone:setup add an accessibility lens`. If your project was set up before version 0.4, run the setup again to migrate the files.

### `/waystone:kickoff`

Defines who the product is for, what goes into the MVP, the main technical decisions and the next blocks. The setup calls it when these are not clear, and you can run it again if the direction changes.

If the project already has docs, it checks them against the code and shows what is out of date or in conflict. What is already good can stay where it is. For decisions that are hard to undo, you can ask for a council, where two or three agents give separate opinions before you decide.

### `/waystone:brainstorm`

Opens a block and talks through the problem and the scope with you, a few questions at a time and always with a recommendation. Decisions are saved during the conversation, so you can stop and continue later.

### `/waystone:spec`

Writes the spec with the goal, the acceptance criteria and the tasks. Each criterion says how it will be proven. No code is written before you approve it.

### `/waystone:implement`

An agent builds each task with tests, and the main session checks the work and makes one commit per task. Independent tasks, such as backend and frontend, run in parallel with up to 3 agents, and you can raise that limit to 5.

In copilot mode, the default, the agent stops and asks when it meets a decision the spec did not settle. With `/waystone:implement autonomous`, it decides, writes it down and shows you at the end. In both modes, you still approve the spec and validate the block.

### `/waystone:review`

Runs every check, reviews the whole block and leaves the app running with test data and a script for you to validate. When you answer "you can close it", it does the push, the pull request or the merge, depending on what you allowed in the setup.

## Review

The reviewer is an agent that did not write the code. It looks at behavior, bugs, security, architecture and code quality. There are also ready-made lenses for React and UI, and you can create your own.

Tasks in sensitive areas, such as login and payments, get one more review before the commit.

Anything blocking is fixed right away. Small, objective problems are fixed together at the end of the block. Anything with a cost or a trade-off comes to you, with a recommendation. There is only one round, so the review does not go on forever.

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
  state.md         where the work is now
  lenses/          extra review lenses
docs/              what belongs to the project
  product.md       who it is for and what goes into the MVP
  roadmap.md       the next blocks
  decisions.md     what was decided and what is still open
  debts.md         what was left for later
  rules/           code architecture and conventions
  topics/          decisions about subjects that span several blocks
  blocks/          one file per block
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
