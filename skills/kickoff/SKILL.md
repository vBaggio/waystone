---
name: kickoff
description: Settles the direction of a project before its first Waystone block, which means who it is for, the MVP scope, the architecture and a short roadmap, with a council of independent advisors for decisions that are expensive to undo. In a project that already has docs, reviews and consolidates them. Use at the start of a project, when its docs are not enough to guide the work, or when its direction changes.
argument-hint: "[what you want to build]"
metadata:
  internal: true
---

Goal: agree on where the project is going and what comes first, with enough detail to open the first block. No code here. The starting point is what the user wrote with the command.

**Where it fits.** The rules of a project depend on its scope and stack, so this comes before the rest of the setup. `/waystone:setup` calls it when the direction is missing or not good enough, and the user can also call it directly.

**Before starting:**
- If `.waystone/config.md` exists, follow its approver, language, paths and Git rules. If not, the approver is the user, the language is the one they are using, and the docs go to the default paths in step 6. Do not ask about the rest: the setup will.
- If the folder is not a Git repo, offer to run `git init`.
- In a new repo with no code, work on the current branch. Otherwise, run `git fetch` and create `docs/kickoff` from the base branch with `--no-track`.

**Record as you go.** Write each decision to its file when it is made, and commit when you pause. Keep a state file (default `docs/state.md`, up to 10 lines) that points to this work, with `/waystone:kickoff` as the next step. If it already points here, read what was recorded and continue from there.

**The approver decides, in any mode.** You ask, research and recommend. Talk in short rounds: a few questions at a time, each with your recommendation. What you can find in the repo, in documents the user gave you or in public documentation, find out instead of asking.

## What already exists

Skip this in an empty project. Otherwise, before the first question, read all the docs (README, product, decisions, roadmap, notes, open issues if you can reach them) and enough code to know what is true today. Then show one table with the subjects of steps 1, 2, 3 and 5:

| Subject | State | Where it is | What you propose |
| --- | --- | --- | --- |

The state is **good**, **thin** (too vague to decide with), **stale** (the code says otherwise), **conflicting** (two places disagree) or **missing**. Give the evidence for anything that is not good. Code shows what was built, not why: what you deduce from it is a guess until the approver confirms it.

Steps 1 to 5 then cover only what is not good. Propose a text from what exists, for the approver to correct, instead of asking from scratch. Where two sources conflict, ask which one holds.

**Where each doc goes.** Right after the table, ask what to do with the docs that are already good. The answer can be the same for all or different for each one:

- **Keep as they are:** they stay where they are, and the config points to them. Recommend this when the team already uses them or the format works.
- **Convert to the Waystone format:** the content goes to the files of step 6, so each fact has one place and the agents read less. Recommend this when the docs are long, mix subjects or repeat each other.

For the docs that are not good, propose one by one: **consolidate**, saying which parts go to which file of step 6, or **retire**, when a doc is stale or fully covered elsewhere.

Only move what was approved, in a commit of its own, without changing the meaning, and fix the links that pointed to it. What does not fit anywhere is shown to the approver, never dropped in silence. Docs made for users or other teams, such as the README, an API reference or a contributing guide, keep their place and format.

## 1. Direction

Who has the problem, what they do about it today, what this product does better, and how the approver will know it works. Write down the few rules the product must never break. Separate what is known from what is a guess, and say how each important guess could be tested cheaply.

## 2. MVP scope

The smallest version that solves the problem for a real user from start to finish. List what is in and what is out. For each item that is in, ask what happens without it. If the product still solves the problem, it is out.

## 3. Architecture

Settle only what the first blocks need or what is expensive to change later: type of application, stack, main data model, module boundaries, how customers' data is separated, login, hosting and how it is tested. Leave the rest open, in writing, with the moment when it must be decided.

Weigh what the approver already knows well: the best stack for a small team is often the one they can debug alone. Check current versions and limits in the official documentation, not from memory.

## 4. Council

Use it for decisions that are expensive to undo and have more than one reasonable answer. Most projects have one to three of these. An obvious choice does not need a council.

- Group the decisions and call two or three `waystone:advisor` agents, in parallel, in a single round. Give each one a different point of view that matters for this decision, such as security, operating cost for a small team, product, or data modeling.
- Give them the context, the constraints and the options. Do not tell them which one you prefer, or what the others said.
- Check any fact that decides the matter before repeating it.
- Show the approver where they agree, where they disagree and why, and your recommendation. Do not hide a disagreement behind an average.

## 5. Roadmap

Blocks in order, numbered from B1, grouped in stages. Each stage ends with something a user can do. Put early whatever could sink the project, such as an integration nobody has tried. Detail only the next three blocks: what is in, what is out and the biggest risk. The others get one line, because they will change.

Add what must be proven or obtained outside the code, and before which block.

## 6. Close

| What | Where |
| --- | --- |
| Direction, rules and MVP scope | product context file (default `docs/product.md`) |
| Architecture and decisions for the whole project, with the reason and the alternative rejected | decisions (default `docs/decisions.md`) |
| Decisions about one subject with blocks ahead | topics (default `docs/topics/`) |
| Stages and blocks | roadmap file (default `docs/roadmap.md`) |
| Folder structure, naming, commands and sensitive areas | decisions, under "For the setup" |

Mark as a proposal whatever the approver did not approve. Each fact lives in one place, and product context and roadmap fit on one page each.

Show a one-screen summary: direction, MVP, main decisions, first three blocks and what is still open. **Stop until the approver approves it.** Then remove the proposal marks from what was approved and commit. If `/waystone:setup` called this skill, go back to it in the same conversation and continue. Otherwise the next step, in the state file and in your answer, is `/waystone:setup` if the project has no `.waystone/config.md`, or `/waystone:brainstorm` for the next block if it has. If you are on a separate branch, explain how it reaches the base branch, since blocks start from there. Suggest starting a new session.
