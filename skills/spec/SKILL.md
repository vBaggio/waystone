---
name: spec
description: Writes the spec of a Waystone feature whose scope is already agreed, and waits for approval. Use after the Waystone brainstorm.
metadata:
  internal: true
---

Read `.waystone/config.md` first. If it does not exist, ask the user to run `/waystone:setup` and stop. `docs/` in this skill is the docs folder set there. If it has a `## Paths` section, the project uses the layout from before version 0.4: use the paths it gives until `/waystone:setup` migrates them. If it has a **Block branch** field, it is from before version 0.5, when a feature was called a block: keep its names, `docs/blocks/` and `b<n>-<name>`, until then.

1. Use the branch and the draft from the brainstorm. With no draft, create the branch and the file by the rules in step 4 of `/waystone:brainstorm`.
2. Rewrite the feature's file using the template below, without losing what the draft recorded. Nothing stays open: ask what is missing. It fits on one page.
3. Change the status to `waiting for approval`, commit, show the spec and **stop until the approver approves it, in any mode**. Once approved, change the status, commit and suggest a new session for `/waystone:implement`: the spec is enough to continue.

If `.waystone/state.md` exists, the project is from before version 0.6: keep it up to date, as its header says, until `/waystone:setup` migrates it.

Rules:
- Every criterion says how it is proven. Without proof, it is not a criterion.
- Up to five tasks. If it does not fit, split the feature. A task delivers testable behavior, not a layer. The exception is a backend and a frontend that can be built at the same time, each with its own tests: settle the contract between them in the spec first.
- Divide the work so that independent tasks can run in parallel, and fill in "depends on" and "touches" with care, because that is what decides it. Do not split a task only to have more agents.
- **Review focus** is for what matters in this feature and the lenses do not cover, such as the speed of an import or compatibility with old data. Suggest one only when there is a reason, and leave `none` otherwise.
- Mark as **sensitive** every task that touches a sensitive area of `.waystone/config.md`.
- Mark as **pattern** the first task of its kind, such as the first module or the first screen. The rest of the project will copy it, so it gets its own stop.
- The spec is enough for the agent: point to the files and the exact sections each task uses. Do not paste code or repeat what is in the docs.
- Decisions for this feature go in Decisions, one line each, with the reason. For a new subject, add a line to the index in `docs/decisions.md`.
- A screen task points to its design, what stays out of it and the states it shows. A screen with no design gets one before approval.
- New files follow the structure in `docs/rules/`. If the feature needs a folder, layer or pattern the rules do not have, ask, and update the rules with the answer.
- A design question goes to the approver. It is never a silent choice.

Write it in the docs language.

```markdown
# <F<n> or ticket code>: <Feature>

**Status:** draft | scoped | waiting for approval | approved on <date> | done on <date>
**Owner:** <name in Git>
**Roadmap:** F<n>, only when the title has a ticket code and the feature is in the roadmap
**Mode:** copilot | autonomous
**Review focus:** none | <what this feature needs looked at with more attention, or an extra lens>

## Result
Filled in at the end, by `/waystone:review`.

## Goal
Two or three lines.

**Out:** what looks like part of it and is not.

## Acceptance criteria
1. <behavior> (proof: <test or check>)

## Tasks
- [ ] 1. <name> · criteria 1 and 2 · sensitive · pattern · depends on: nothing · touches: <packages> · decisions: <file and section>

## Deviations
None.

## Pending
What the reviews of each task found and did not block. Emptied by `/waystone:review`.

## Decisions
| Decision | Reason or scope |
| --- | --- |
```
