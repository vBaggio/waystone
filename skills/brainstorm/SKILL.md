---
name: brainstorm
description: Opens a block of work in a Waystone project. Talks through the problem and the scope before the spec. Use when the user wants to start a block or think an idea through.
argument-hint: "[what you want to build]"
metadata:
  internal: true
---

Goal: reach a scope you and the approver understand the same way. No code and no spec here.

Read `.waystone/config.md` first: it has the approver, language, paths and Git rules. If it does not exist, ask the user to run `/waystone:setup` and stop.

A new session erases the conversation, but not the block's draft. If the state file points to a draft of this block, switch to its branch, read it and continue from there.

1. Read only what touches the subject: the product context, the subject's file in topics, and this block's part of the debts. A closed decision is not reopened without a new reason. The index in the decisions file says where each subject was decided. From a related earlier block, read only the Result, and its Decisions if you will change what it did.
2. Talk: a few questions at a time, each with your recommendation. Whatever the code or the docs can answer, find out instead of asking.
3. Question the size: does this solve the user's problem? Does it have to be in this block?
4. Record each decision right away: for this block only, in the draft; for a subject with more blocks ahead, in topics; for the whole project, in decisions.

   **Draft:** create it at the first decision or scope choice. Run `git fetch`, create the block's branch from the base branch with `--no-track`, and the block's file with `**Status:** draft`, Goal, Out, Open (what is still undecided) and Decisions. The block's number is the one in the roadmap, if it is there; otherwise, the next after the highest among the roadmap, the block files and the branches. In the state file, point to the draft, with `/waystone:brainstorm` as the next step. Update the draft after each answer. Commit it when you pause and before switching branch or worktree, because without a commit it is invisible elsewhere.
5. Close with a short summary: what is in, what is out and the risks. Once the approver agrees, record it in the draft, change the next step in the state file to `/waystone:spec`, commit, and continue to `/waystone:spec`.
