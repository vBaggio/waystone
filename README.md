<p align="center"><img src="assets/banner.png" alt="Waystone: spec-driven development that travels light"></p>

<p align="center">
  <a href="https://code.claude.com/docs/en/plugins"><img alt="Claude Code plugin" src="https://img.shields.io/badge/Claude_Code-plugin-1fa0a0?style=flat-square"></a>
  <a href="https://antigravity.google/docs/plugins"><img alt="Antigravity plugin" src="https://img.shields.io/badge/Antigravity-plugin-3f7fd0?style=flat-square"></a>
  <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-5b4a86?style=flat-square"></a>
</p>

<p align="center">en | <a href="README.pt-BR.md">pt-br</a></p>

**The lightweight, flexible alternative to traditional spec-driven development (SDD) frameworks.**

Waystone is for software engineers, solo or in small teams, who want to build an MVP or scale a small project with Claude Code or Antigravity. You get what makes SDD work, which is agreeing on what to build before the code exists, without the pile of documents and fixed roles that usually comes with it.

You approve a one-page spec, agents build it with tests, a separate agent reviews it, and you validate the result. The stack, the conventions and how much the agent decides alone are up to you.

```text
→ light: one page per spec, up to five tasks
→ flexible: your stack, your conventions, your review rules
→ persistent: decisions and progress live in the repo
→ proportional: extra review only where mistakes cost the most
→ yours: you approve what gets built and what ships
```

## Why Waystone?

AI agents forget what you decided yesterday, fill gaps with guesses and call things done before they are. Most fixes for that add ceremony. Waystone adds the least that works:

- **Run `/clear` without fear.** Decisions, progress and open debts live in your repo as plain Markdown. A new session, another machine or a teammate picks up where you left off.
- **Specs you will read.** One page and up to five tasks, where every criterion says how it will be proven.
- **Done means proven.** The main session runs the tests itself, and a reviewer that did not write the code checks the block.
- **Review that ends.** One round, and only blocking problems get fixed. Login, payments and the other areas you mark as sensitive get an extra review before the commit.
- **Stay in the loop, or step away.** Copilot mode asks along the way. Autonomous mode decides, records every choice and brings you the result.
- **A council for the hard calls.** When a decision is expensive to undo, independent agents argue it from different points of view, and you decide.
- **Light on context.** The plugin adds about 400 tokens to a session. Everything else loads only when you run a command.

Does your project need sign-off from several departments? A heavier process will serve you better.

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

It checks if the project has a clear direction. If it is still an idea, or the docs are thin or out of date, it offers to work that out with you first. Then it writes the config.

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

- **Direction first:** if the docs do not say who the product is for, what is in scope, the main architecture decisions and what comes next, it shows what is missing and offers `kickoff`. You can go on without it.
- **`standard`** uses ready-made choices, taken from a real product built by one engineer. It asks who approves, the language, the sensitive areas and the rules your product must never break.
- **`custom`** goes through every choice with you.
- **A topic** changes one part later: `/waystone:setup add an accessibility lens`.
- **Writes:** `.waystone/config.md`, code conventions, review lenses and a short section in `AGENTS.md`. It shows the list before writing.

### `/waystone:kickoff [idea]`

Settles where the project is going: who it is for, what the MVP includes, the architecture and a short roadmap. `setup` calls it when needed, and you can run it yourself when the direction changes.

- **New project:** starts from your idea and works it out with you.
- **Existing project:** reviews the docs against the code, shows what is good, thin, stale or conflicting, and proposes how to fill the gaps. You choose if the good docs stay as they are or move to the Waystone format, and nothing changes without your approval.
- **Council:** for decisions that are expensive to undo, two or three agents give independent opinions, each from a different point of view. You see where they disagree, and you decide.
- **Writes:** product context, decisions and roadmap, in `docs/`.
- **Stops:** for your approval of the final summary.

### `/waystone:brainstorm [idea]`

Opens a block. It talks through the problem and the scope, a few questions at a time, each with a recommendation.

- **Writes:** a draft with every decision, as you make it. If you stop halfway, run it again and it continues from the draft.
- **Stops:** when you both agree on what is in and what is out.

### `/waystone:spec`

Turns the draft into a one-page spec: goal, acceptance criteria and tasks. Every criterion says how it will be proven.

- **Writes:** the block's file, on the block's branch.
- **Stops:** for your approval, always. No code is written before it.

### `/waystone:implement [copilot | autonomous]`

Builds the approved spec. An implementer agent writes each task with its tests, the main session checks the result, and each task becomes one commit.

- **Sensitive tasks** get an independent review before the commit.
- **Mode:** the argument changes the mode for this block. See [Copilot or autonomous](#copilot-or-autonomous).
- **Resume:** run it again after an interruption, and it continues from the tasks still open.

### `/waystone:review`

Closes the block. It runs every check, reviews the whole block once, fixes what is blocking and prepares your validation.

- **You get:** the app running with throwaway data, or the commands to run, plus a script to follow and the decisions the agent made alone.
- **Stops:** for your validation, always.
- **"You can close it"** then does what you allowed in the setup: push, pull request or merge with CI green.

## What goes into your repo

```text
.waystone/
  config.md        who approves, sensitive areas, commands, Git rules, paths
  rules/           your code conventions, one file per area
  lenses/          extra review lenses, if you chose any
AGENTS.md          a short section about the workflow
CLAUDE.md          one line that imports AGENTS.md
docs/
  state.md         where the project is now, in up to 10 lines
  decisions.md     decisions for the whole project
  debts.md         what was left for later
  blocks/          one file per block
  topics/          decisions about subjects with more blocks ahead
  product.md       product context, if you used kickoff
  roadmap.md       roadmap, if you used kickoff
```

It is all plain Markdown, and you can edit it by hand. Both tools read the same files, so a block started in one can continue in the other. The setup can use other paths if your docs already have a place.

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
- Review is one round and fixes only what is blocking. You choose what to do with the rest.

## Review

The reviewer is a separate agent that did not write the code. It looks through lenses:

- **Always on:** behavior, bugs, security and code.
- **Optional:** React and UI come ready to adapt. The UI lens opens the app in the browser and checks states, keyboard, sizes and text.
- **Yours:** ask for one with `/waystone:setup add a <subject> lens`.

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
