---
name: setup
description: Sets up Waystone in a project, or changes one part of an existing setup. The first command to run, in a new or an existing project. Checks if the project has a clear direction, finds the stack, commands and conventions, interviews the user about the rest, and writes the project's own rules. Run once per project, and again to change a topic.
argument-hint: "[standard | custom | a topic to change, such as: add an accessibility lens]"
disable-model-invocation: true
metadata:
  internal: true
---

Goal: write down how this project works, so the other Waystone skills can stay generic. Write only what the user confirmed. Process rules invented on the first day are noise; the good ones come later, from real friction, through `/waystone:review`. Code architecture is the exception: with no rules, each agent invents its own.

The paths `templates/`, `guides/`, `lenses/` and `presets/` below are inside this skill's own folder. Open them with the file reading tool, because a shell command outside the project asks for permission. Read `guides/asking.md` before the first question.

**With a topic in the arguments and an existing `.waystone/config.md`:** change only that topic, following the matching steps below, and check it yourself at the end.

**With no topic and an existing `.waystone/config.md`:** keep what is settled and cover only what is missing. If the config has a `## Paths` section or a **Block branch** field, or `.waystone/state.md` exists, offer the migration in step 6.

## 1. Look before asking

Read what exists: `AGENTS.md`, `CLAUDE.md`, `.claude/`, `.agents/`, README, docs, build files, CI, lint settings, a few representative source files and the recent Git history. Work out the stack, commands, default branch, folder structure, conventions in use and the docs that already play a role below. In an existing project, conventions come from the code.

If the project is not a Git repo, say that Waystone needs one and offer to run `git init`.

## 2. Is there a direction?

The rules depend on the scope and the stack, so check this before asking about rules. The direction is good enough when the docs, confirmed by the code, answer all of these:

1. Who it is for and which problem it solves.
2. What is in the current version or MVP, and what is out.
3. The stack and the main architecture decisions, with the reason for the ones that are expensive to change.
4. What comes next: for the first features, what is in, what is out and how to know each is done.

A leaning, such as "probably" or "we could", does not answer any of them.

Show the result in up to six lines: what is clear, and what is missing, vague, stale or conflicting, with the file where you saw it. Then:

- **Good enough:** go on. Use these docs without asking again. What is under "For the setup" in the decisions file moves to its final place.
- **Empty project, or not good enough:** recommend `/waystone:kickoff` and say what it would do here: settle the direction from the idea, or review and consolidate what exists. If the user accepts, follow that skill now, and once its result is approved come back and continue from step 3.
- **The user prefers to go on without it:** respect that and do not insist. The gaps go to Open, in the decisions file, with the feature each must be decided before.

## 3. Standard or custom

Show in a few lines what you found and offer two paths, unless the arguments already choose one:

- **Standard (recommended):** the choices in `presets/standard.md`. Ask only what that file says cannot be guessed, all at once.
- **Custom:** the full interview in step 5.

## 4. Code architecture

In both paths, follow `guides/architecture.md`: understand, research, recommend, and let the user accept, adjust or bring their own. Agree on the rigor too. Do this even if nobody brings it up, because moving code later is expensive. If the kickoff or an existing doc already settled part of it, start from there.

## 5. Interview

Ask only what the repo cannot tell you. Use the question tool if there is one, a few questions at a time, each with your recommendation first. Skip what is already clear.

1. **Product:** what it does, for whom, and the two or three rules that must never break.
2. **People and language:** who approves, which areas they know less (those get extra lenses and plainer explanations), the language for conversation and docs, and the language for code.
3. **Mode:** copilot stops at open decisions and pattern tasks. Autonomous decides, records, closes the feature without asking and brings everything at the end. This is the default; each feature can change it. Also how many implementers can work at the same time: 3 is the standard and 5 the most. More is faster and spends tokens faster too.
4. **Sensitive areas:** where a mistake costs the most, such as login, separation between customers, payments or untrusted files. Suggest them from the product and the code.
5. **Commands:** affected tests, full check, how to run the app with throwaway data, and any check that CI does not run.
6. **Review lenses**, the points of view the final review uses. Ask this in both paths, as one question with the proposal ready for this project:
   - **Standard:** one reviewer with behavior, bugs, security, architecture and code, plus `react` if the project uses React, and another one for `ui` if it has screens.
   - **Suggested for this project:** at most one or two more, only when the product or the code clearly asks for it, with the reason. Examples: performance in something that processes large files, accessibility in a public site, a legal rule in health or finance, or an area the approver knows less. With no clear reason, suggest none.
   - **The user can add** any other, and **remove** what they do not want: architecture, code, `react` and `ui` can go. Behavior, bugs and security stay, because closing a feature depends on them. In the custom path, say that architecture and code can have a reviewer of their own (`split`), which may find more details there and spends more tokens.

   A new lens is a short file with what to look for, how to check it and what not to ask for. Show it before writing.
7. **Names:** how features are told apart and how branches are named. Waystone's numbers (`f1-login`), the code from a project management tool such as Jira (`PROJ-123-login`), or a pattern of the user's own with `{id}` and `{name}` (`feature/PROJ-123-login`). Propose what the branches and commits of the repo already use. In the standard path, ask only if they show ticket codes or a pattern, or the user mentions a tool. Changing it later keeps the names of the features that already exist.
8. **Closing:** what closing a feature does: push only, push and pull request, or also the merge with CI green. Say that in copilot mode it waits for the user to close the feature, and that in autonomous mode it happens without asking, including the merge if it is in. When more than one person works in the repo, also ask about **Share drafts**: pushing each feature's branch from the draft on, so the others see who has what. The standard is `no`.
9. **Docs folder:** `docs/`, unless it already has another use.

**Not configurable, in either path.** If asked, explain that these are what makes the workflow hold:
- The user approves the spec. In copilot mode they also close the feature, after validating it or only reading the overview.
- Sensitive tasks are reviewed before the commit.
- Review is one round. It fixes what is blocking and the small objective fixes, and the rest is the approver's choice.
- The agent stops before anything that cannot be undone.

## 6. Where things go

The places are fixed, so that no skill or agent has to look for them. The test: if Waystone were removed tomorrow, would this still matter? If yes, it belongs to the project.

- **`.waystone/`, how the agents work:** `config.md`, `lenses/`.
- **`docs/`, the project:** `product.md`, `roadmap.md`, `decisions.md`, `debts.md`, `rules/`, `topics/`, `features/`.

**Docs that already exist.** For each one that plays a role above, if the kickoff did not ask yet, ask once:
- **Convert:** the content moves to the fixed file, and links to the old one are fixed. Recommend this when docs are long, mix subjects or repeat each other.
- **Keep:** the doc stays where it is, and the fixed file is one line that points to it, plus only what the doc does not cover. Recommend this when other people or tools use it. A rules folder a tool loads by itself, such as `.claude/rules/`, is kept this way.

Either way each subject ends in one place. Do not leave half a doc moved. Docs made for users or other teams, such as the README, are left alone.

**Migration from before version 0.4.** With no feature in progress, propose: `.waystone/rules/` to `docs/rules/`, `docs/state.md` removed as in the migration from before 0.6, other paths of the old `## Paths` to the fixed ones by the choice above, the config rewritten from the template with the same values, and the references in `AGENTS.md`. Use `git mv`, in a commit of its own. With a feature in progress, close it first.

**Migration from before version 0.5,** when a feature was called a block. With none in progress, propose, also in a commit of its own: `docs/blocks/` to `docs/features/`, its files from `b<n>-<name>.md` to `f<n>-<name>.md`, the same numbers in the roadmap, and the links to them. In the config, **Block branch** becomes **Feature branch**, and `"You can close it" authorizes` becomes **Closing a feature does**, after you ask if it also counts in autonomous mode, without asking each time. Old branches and commits keep their names.

**Migration from before version 0.6,** when the state file recorded where the work was. With no feature in progress in any branch, local or remote, propose, in a commit of its own: remove `.waystone/state.md` (or `docs/state.md`), replace the line that imports it and the line about updating it in `AGENTS.md` with what `templates/agents-md.md` has now, and add **Share drafts** to the config. Before removing the file, show what it says that Git and the feature files do not, and move it where it belongs. Everyone who works in the repo has to update the plugin, because an older version creates the file again.

## 7. Show, then write

Show the list of files to create or change, with the main content of each, and wait for approval. If the project already has code or a remote, work on a branch, `chore/waystone-setup`, from the base branch with `--no-track`, or on the one the kickoff opened. Never overwrite: merge into what exists, and ask when two rules conflict.

Write `.waystone/config.md` first, then the rules, and `AGENTS.md` last, so it never points to something that does not exist. Everything works in both Claude Code and Antigravity, so the instructions live in `AGENTS.md`, which Antigravity reads, and `CLAUDE.md` only imports it. If `CLAUDE.md` already has content, keep it and add the import.

| File | From | Content |
| --- | --- | --- |
| `.waystone/config.md` | `templates/config.md` | readiness, people, mode, rigor, sensitive areas, commands, Git, docs folder, lenses |
| `AGENTS.md` | `templates/agents-md.md` | short section: how to find where the work is, and each rules file, with when to read it |
| `CLAUDE.md` | new, or one line added | the line `@AGENTS.md` |
| `docs/rules/<area>.md` | `templates/rules.md` | the approved architecture, one file per area |
| `.waystone/lenses/<name>.md` | `lenses/` or new | adapted to the project, with what does not apply removed |
| `docs/decisions.md`, `docs/debts.md` | `templates/` | in the docs language |

Keep the field labels of `.waystone/config.md` in English, because the skills and the push guard look for them. Values can be in any language. Headings in the other docs follow the docs language.

Everything in `AGENTS.md` is read in every session, so keep it short and point to the rest.

Leave no placeholder behind. What has no answer yet goes to Open, in `docs/decisions.md`, with the feature it must be decided before. In an empty project that includes the commands.

## 8. Check

Run every command you wrote, when there is something to run. Then follow `guides/readiness.md` for the setup and the direction together. The setup is not done before Readiness is filled in.

## 9. Close

List what was created and what was left open, with when each item has to be decided. Offer to commit. Features start from the base branch, so the setup has to reach it before the first one: say so, and explain how in this project. Then suggest a new session and `/waystone:brainstorm` for the first feature.
