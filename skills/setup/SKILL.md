---
name: setup
description: Sets up Waystone in a project, or changes one part of an existing setup. The first command to run, in a new or an existing project. Checks if the project has a clear direction, finds the stack, commands and conventions, interviews the user about the rest, and writes the project's own rules. Run once per project, and again to change a topic.
argument-hint: "[standard | custom | a topic to change, such as: add an accessibility lens]"
disable-model-invocation: true
metadata:
  internal: true
---

Goal: write down how this project works, so the other Waystone skills can stay generic. Write only what the user confirmed. Rules invented on the first day are noise; the good ones come later, from real friction, through `/waystone:review`.

The paths `templates/`, `lenses/` and `presets/` below are inside this skill's own folder.

**With a topic in the arguments and an existing `.waystone/config.md`:** change only that topic, following the matching steps below.

## 1. Look before asking

Read what exists: `AGENTS.md`, `CLAUDE.md`, `.claude/`, `.agents/`, README, docs, build files, CI, lint settings, a few representative source files and the recent Git history. Work out the stack, commands, default branch, folder structure, conventions in use and the docs that already play a role below. In an existing project, conventions come from the code.

If the project is not a Git repo, say that Waystone needs one and offer to run `git init`.

## 2. Is there a direction?

The rules depend on the scope and the stack, so check this before asking about rules. The direction is good enough when the docs, confirmed by the code, answer all of these:

1. Who it is for and which problem it solves.
2. What is in the current version or MVP, and what is out.
3. The stack and the main architecture decisions, with the reason for the ones that are expensive to change.
4. What comes next, at least the first block.

Show the result in up to six lines: what is clear, and what is missing, vague, stale or conflicting, with the file where you saw it. Then:

- **Good enough:** go on. Use these docs without asking again. What is under "For the setup" in the decisions file moves to its final place.
- **Empty project, or not good enough:** recommend `/waystone:kickoff` and say what it would do here: settle the direction from the idea, or review and consolidate what exists. If the user accepts, follow that skill now, and once its result is approved come back and continue from step 3.
- **The user prefers to go on without it:** respect that and do not insist. What does not exist yet stays as `to be defined`, and the gaps go to debts.

## 3. Standard or custom

Show in a few lines what you found and offer two paths, unless the arguments already choose one:

- **Standard (recommended):** the choices in `presets/standard.md`. Ask only what that file says cannot be guessed, all at once.
- **Custom:** the full interview in step 4.

## 4. Interview

Ask only what the repo cannot tell you. Use the question tool if there is one, a few questions at a time, each with your recommendation first. Skip what is already clear.

1. **Product:** what it does, for whom, and the two or three rules that must never break.
2. **People and language:** who approves, which areas they know less (those get extra lenses and plainer explanations), the language for conversation and docs, and the language for code.
3. **Mode:** copilot stops at open decisions and pattern tasks. Autonomous decides, records, and brings everything at the end. This is the default; each block can change it.
4. **Sensitive areas:** where a mistake costs the most, such as login, separation between customers, payments or untrusted files. Suggest them from the product and the code.
5. **Commands:** affected tests, full check, how to run the app with throwaway data, and any check that CI does not run.
6. **Code conventions:** confirm the ones you found. In a new or small project, agree on the folder structure and naming before the first block, because moving packages later is expensive.
7. **Lenses:** behavior, bugs, security and code are always on. Offer `react` and `ui` if they fit, and propose one for any area the approver knows less.
8. **Closing:** what "you can close it" authorizes: push only, push and pull request, or also the merge with CI green.
9. **Docs:** where state, decisions, debts, topics and blocks live. Reuse what exists.

**Not configurable, in either path.** If asked, explain that these are what makes the workflow hold:
- The user approves the spec and validates the end of the block.
- Sensitive tasks are reviewed before the commit.
- Review is one round and fixes only what is blocking.
- The agent stops before anything that cannot be undone.

## 5. Show, then write

Show the list of files to create or change, with the main content of each, and wait for approval. Never overwrite: merge into what exists, and ask when two rules conflict.

Write `.waystone/config.md` first, then the rules, and `AGENTS.md` last, so it never points to something that does not exist. Everything works in both Claude Code and Antigravity, so the instructions live in `AGENTS.md`, which Antigravity reads, and `CLAUDE.md` only imports it. If `CLAUDE.md` already has content, keep it and add the import. If the project already has a rules folder, such as `.claude/rules/`, keep using it and set its path in the config.

| File | From | Content |
| --- | --- | --- |
| `.waystone/config.md` | `templates/config.md` | people, mode, sensitive areas, commands, Git, paths, lenses |
| `AGENTS.md` | `templates/agents-md.md` | short section, pointing to the state file and the rules |
| `CLAUDE.md` | new, or one line added | the line `@AGENTS.md` |
| `.waystone/rules/<area>.md` | confirmed conventions | one file per area, listed in `AGENTS.md` with when to read it |
| `.waystone/lenses/<name>.md` | `lenses/` or new | adapted to the project, with what does not apply removed |
| state, decisions and debts | `templates/` | in the docs language |

Keep the field labels of `.waystone/config.md` in English, because the skills and the push guard look for them. Values can be in any language. Headings in the other docs follow the docs language.

Everything in `AGENTS.md` is read in every session, so keep it short and point to the rest.

## 6. Close

Check that every path and command you wrote exists or runs. List what was created and what was left open. Offer to commit. Blocks start from the base branch, so the setup has to reach it before the first one: say so, and explain how in this project. Then suggest a new session and `/waystone:brainstorm` for the first block.
