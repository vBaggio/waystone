---
name: spec
description: Writes the spec of a Waystone block whose scope is already agreed, and waits for approval. Use after the Waystone brainstorm.
metadata:
  internal: true
---

Read `.waystone/config.md` first. If it does not exist, ask the user to run `/waystone:setup` and stop.

1. Use the branch and the draft from the brainstorm. With no draft, create the branch and the file by the rules in step 4 of `/waystone:brainstorm`.
2. Rewrite the block's file using the template below, without losing what the draft recorded. Nothing stays open: ask what is missing. It fits on one page.
3. Update the state file, show the spec and **stop until the approver approves it, in any mode**. Once approved, change the status, commit and suggest a new session for `/waystone:implement`: the spec and the state are enough to continue.

Rules:
- Every criterion says how it is proven. Without proof, it is not a criterion.
- Up to five tasks. If it does not fit, split the block. A task delivers testable behavior, not a layer.
- Mark as **sensitive** every task that touches a sensitive area of `.waystone/config.md`.
- Mark as **pattern** the first task of its kind, such as the first module or the first screen. The rest of the project will copy it, so it gets its own stop.
- The spec is enough for the agent: point to the files and the exact sections each task uses. Do not paste code or repeat what is in the docs.
- Decisions for this block go in Decisions, one line each, with the reason. For a new subject, add a line to the index in the decisions file.
- A screen task points to its design, what stays out of it and the states it shows. A screen with no design gets one before approval.
- A design question goes to the approver. It is never a silent choice.

Write it in the docs language.

```markdown
# B<n>: <Block>

**Status:** draft | waiting for approval | approved on <date> | done on <date>
**Mode:** copilot | autonomous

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

## Decisions
| Decision | Reason or scope |
| --- | --- |
```
