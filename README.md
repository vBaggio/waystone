<p align="center"><img src="assets/banner.png" alt="Waystone: spec-driven development that travels light"></p>

<p align="center">
  <a href="https://code.claude.com/docs/en/plugins"><img alt="Claude Code plugin" src="https://img.shields.io/badge/Claude_Code-plugin-1fa0a0?style=flat-square"></a>
  <a href="https://antigravity.google/docs/plugins"><img alt="Antigravity plugin" src="https://img.shields.io/badge/Antigravity-plugin-3f7fd0?style=flat-square"></a>
  <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-5b4a86?style=flat-square"></a>
</p>

<p align="center">en | <a href="README.pt-BR.md">pt-br</a></p>

**The lightweight, flexible alternative to traditional spec-driven development (SDD) frameworks.**

Waystone is for devs, solo or in small teams, who want to build an MVP or scale a small project with Claude Code or Antigravity. It takes the best of SDD, which is defining what to build before writing any code, and leaves out the ceremony of the big frameworks.

You approve a one-page spec, one agent builds and tests it, another reviews it, and you validate the result at the end. The stack, the conventions and how much the agent can decide alone are up to you.

## Why Waystone?

Ever tried an SDD framework and watched your agent spin up a dozen subagents, fill the repo with Markdown files and burn through your tokens before the first line of code? That is the problem Waystone tries to solve.

Working with no process at all does not help either: the agent forgets what you decided yesterday, guesses when something is missing and says it is done too early. Waystone sits in the middle:

- You stay in control. No block gets built without your approval, and you are the one who validates the result. To follow closely, use copilot mode, which asks along the way. In autonomous mode, the agent decides, writes down what it decided and shows you at the end.
- The process fits a small project. Each block of work has a single file, with a one-page spec and at most five tasks, and goes through one round of review.
- It helps save tokens and context. Specs are short, each agent reads only what its task needs, and you set how many work at the same time.
- Decisions and progress live in the repo, in Markdown. You can run `/clear` between steps, change machines or move from Claude Code to Antigravity without losing what was agreed.
- The review is done by another agent, which did not write the code, and only a serious problem holds the block. Login, payments and other sensitive areas get one more review.
- For decisions that are expensive to undo, you can hear a council: two or three agents give separate opinions, and you decide.

If your project needs sign-off from several departments, a heavier process will serve you better.

**Jump to:** [Quick start](#quick-start) · [How it works](#how-it-works) · [Commands](#commands) · [What goes into your repo](#what-goes-into-your-repo) · [Modes](#copilot-or-autonomous) · [Review](#review) · [Requirements](#requirements)

## See it in action

A shortened example, for a library that splits bills between friends:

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

**1. Install.** In your terminal:

```bash
npx vbaggio/waystone
```

It finds Claude Code and Antigravity on your machine and installs the plugin with their own commands. Run it again to update. Support for Antigravity is experimental.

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

If the commands do not show up, start a new session. Antigravity lists them without the prefix: `/waystone:spec` is `/spec`.

**2. Prepare the project.** Open your tool in the project's folder, new or existing, and run:

```text
/waystone:setup
```

It checks if the project has a clear direction. If it is still an idea, or the docs are thin or out of date, it offers to work that out with you first. Then it recommends a code architecture for you to accept or adjust, and writes the config.

Commit the result to your main branch. Blocks start from there.

**3. Build the first block.**

```text
/waystone:brainstorm <what you want to build>
```

Each command tells you the next one. You can run `/clear` between steps, because what matters is already in the repo.

## How it works

```text
once per project     setup  (calls kickoff if the direction is not clear)

for each block       brainstorm  →  spec  →  implement  →  review
you                  decide         approve                 validate and close
```

Work is split into blocks, and each block fits in a one-page spec with up to five tasks. It gets its own branch and its own file, which starts as a draft, becomes the spec and ends with a summary for the next block.

Small fixes skip the brainstorm and the spec: ask for the fix, and it gets its own branch, a test and one review.

## Commands

### `/waystone:setup [standard | custom | topic]`

Start here, in a new or an existing project. Writes down how your project works, so the other commands can follow it. It reads the repo first and asks only about what it could not find.

- **Code architecture:** it recommends folders, layers, naming and patterns for your stack, after checking the official docs. Accept it, adjust it, or point to a repo you like. You also choose the rigor, which is how much of it the review enforces. See [Review](#review).
- **Direction first:** if the docs do not say who the product is for, what is in scope, the main architecture decisions and what comes next, it shows what is missing and offers `kickoff`. You can go on without it.
- **`standard`** uses ready-made choices for the rest, taken from a real product built by one engineer. It asks who approves, the language, the sensitive areas and the rules your product must never break.
- **`custom`** goes through every choice with you.
- **A topic** changes one part later: `/waystone:setup add an accessibility lens`.
- **Final check:** an agent that did not take part looks for loose ends, and you settle each one or leave it open with a deadline. The result is saved, so it runs only once.
- **Writes:** `.waystone/config.md`, code conventions, review lenses and a short section in `AGENTS.md`. It shows the list before writing. Run it again in a project from before version 0.4, and it offers to move the files to the new places.

### `/waystone:kickoff [idea]`

Settles where the project is going: who it is for, what the MVP includes, the architecture and a short roadmap. `setup` calls it when needed, and you can run it yourself when the direction changes.

- **New project:** starts from your idea and works it out with you.
- **Existing project:** reviews the docs against the code, shows what is good, thin, stale or conflicting, and proposes how to fill the gaps. You choose if each good doc stays where it is, with a pointer to it, or moves to the Waystone format, and nothing changes without your approval.
- **Council:** for decisions that are expensive to undo, two or three agents give independent opinions, each from a different point of view. You see where they disagree, and you decide.
- **Roadmap:** each of the next three blocks says what is in, what is out, what it depends on and when it is done. A "maybe" goes to the open list, with a deadline.
- **Writes:** product context, decisions and roadmap, in `docs/`.
- **Stops:** for your approval of the final summary.

### `/waystone:brainstorm [idea]`

Opens a block. It talks through the problem and the scope, a few questions at a time, each with a recommendation.

- **Checks first:** if the setup was never checked, or an open decision affects this block, it settles that with you before going on. You can choose to go on anyway.
- **Writes:** a draft with every decision, as you make it. If you stop halfway, run it again and it continues from the draft.
- **Stops:** when you both agree on what is in and what is out.

### `/waystone:spec`

Turns the draft into a one-page spec: goal, acceptance criteria and tasks. Every criterion says how it will be proven.

- **Writes:** the block's file, on the block's branch.
- **Stops:** for your approval, always. No code is written before it.

### `/waystone:implement [copilot | autonomous]`

Builds the approved spec. An implementer agent writes each task with its tests, the main session checks the result, and each task becomes one commit.

- **Sensitive tasks** get an independent review before the commit.
- **In parallel:** tasks that do not depend on each other, such as the backend and the frontend, run at the same time. The standard is up to 3 agents, and you can set from 1 to 5.
- **Mode:** the argument changes the mode for this block. See [Copilot or autonomous](#copilot-or-autonomous).
- **Resume:** run it again after an interruption, and it continues from the tasks still open.

### `/waystone:review`

Closes the block. It runs every check, fixes the small problems noted along the way, reviews the whole block once and prepares your validation.

- **You get:** the app running with throwaway data, or the commands to run, plus a script to follow and the decisions the agent made alone.
- **Stops:** for your validation, always.
- **"You can close it"** then does what you allowed in the setup: push, pull request or merge with CI green.

## What goes into your repo

```text
.waystone/
  config.md        who approves, mode, rigor, sensitive areas, commands, Git rules
  state.md         where the work is now, in up to 10 lines
  lenses/          extra review lenses, if you chose any
docs/
  product.md       who it is for and what the MVP includes
  roadmap.md       the next blocks
  decisions.md     decisions for the whole project, and what is still open
  debts.md         what was left for later
  rules/           code architecture and conventions, one file per area
  topics/          decisions about subjects with more blocks ahead
  blocks/          one file per block
AGENTS.md          a short section about the workflow
CLAUDE.md          one line that imports AGENTS.md
```

`.waystone/` is how the agents work, and `docs/` is your project. The places are fixed, so no agent has to look for them. If you already have a good doc, it can stay where it is, and the fixed file only points to it. You can also use another folder instead of `docs/`.

It is all plain Markdown, and you can edit it by hand. Both tools read the same files, so a block started in one can continue in the other.

Prompts are in English. Conversations and project docs follow the language you choose.

## Copilot or autonomous

| | Copilot | Autonomous |
| --- | --- | --- |
| A decision the spec does not settle | asks you | decides and records it in the spec |
| The first module or screen of each kind | stops for your approval | goes on and shows it at the end |
| New technology, product scope, visual direction | asks you | leaves it for you and takes another path |
| Serious risk, such as data loss | stops | stops |

These stay fixed in both modes:

- You approve the spec and validate the result.
- Tasks in sensitive areas are reviewed before the commit.
- Review is one round. It fixes what is blocking and the small objective problems, and you choose what to do with the rest.

## Review

The reviewer is a separate agent that did not write the code. It looks through lenses:

- **Always on:** behavior, bugs, security, architecture and code.
- **Optional:** React and UI come ready to adapt. The UI lens opens the app in the browser and checks states, keyboard, sizes and text.
- **Yours:** ask for one with `/waystone:setup add a <subject> lens`.

What it finds goes one of three ways:

| | What it is | What happens |
| --- | --- | --- |
| Blocking | a bug, a security risk, a criterion not met or a rule broken | fixed right away |
| Quick fix | objective, a few lines, one sensible way to do it | fixed in one batch at the end of the block, and listed for you |
| To decide | has a cost or a trade-off, or is rare | you see the cost and a recommendation, and choose |

The architecture lens compares the code with the rules you approved in `docs/rules/`. The rigor says what blocks the review:

| Rigor | What blocks | Good for |
| --- | --- | --- |
| `strict` | any rule you approved | a product that will grow, or a dev with a defined standard |
| `guided` | folders, layers and dependencies. The rest is a suggestion | most projects |
| `free` | no architecture rule. Bugs, security and tests still count | prototypes and experiments |

Change it at any time with `/waystone:setup rigor`. It applies from then on, and existing code is not refactored.

## Requirements

- [Claude Code](https://code.claude.com/docs/en/overview) or [Antigravity](https://antigravity.google)
- [Git](https://git-scm.com)

<details>
<summary>Optional tools</summary>

- **[Node.js](https://nodejs.org)** 18 or later, to install with `npx`.
- **[jq](https://jqlang.org)** turns on the push guard, a hook that stops the agent from pushing straight to `main` or another protected branch. Without it, everything else works the same. The guard catches accidents, so keep branch protection on in your Git host. It only acts in projects with `.waystone/config.md`.
- **[GitHub CLI](https://cli.github.com)** lets the agent open and merge pull requests on GitHub.

</details>

## Update and uninstall

| | Claude Code | Antigravity |
| --- | --- | --- |
| Update | `npx vbaggio/waystone`, or `claude plugin marketplace update waystone`, then `claude plugin update waystone@waystone` | `npx vbaggio/waystone`, or `agy plugin install https://github.com/vbaggio/waystone` |
| Uninstall | `claude plugin uninstall waystone@waystone` | `agy plugin uninstall waystone` |

Uninstalling keeps the files in your repo.

## Feedback

Found a problem or have an idea? [Open an issue](https://github.com/vbaggio/waystone/issues).

## License

[MIT](LICENSE)
