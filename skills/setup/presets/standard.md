# Standard setup

Ready-made choices, taken from a real product built with this workflow by one engineer.

## Ask only this

Skip what the repo, the docs or the conversation already answer.

1. Who approves, and which areas they know less.
2. The language for conversation and docs, and the one for code.
3. The sensitive areas. Suggest them from the product and the code.
4. The two or three rules the product must never break.

## Choices

| Subject | Standard |
| --- | --- |
| Mode | copilot; autonomous per block, with `/waystone:implement autonomous` |
| Reserved to the approver | new technology or library, global state, product scope, visual direction |
| Lenses | the four core ones; `react` if the project uses React; `ui` if it has screens |
| "You can close it" authorizes | push, pull request and merge with CI green |
| Branches | `b<n>-<name>` for a block, `fix/<name>` for a small fix, always from the remote base branch |
| Docs | state, decisions, debts, topics and blocks in `docs/`; roadmap and product context if they exist |
| Commands | the ones found in the repo |
| Code conventions | one rules file per area, with what the code or the kickoff docs already show. A rule a machine can check becomes lint or a test |
| Browser tests, if the project has them | the central paths, login and separation between customers, up to five new ones per block. Variations go in faster tests |
| Pattern tasks | the first module and the first screen stop for approval, and their paths go to the rules file |

If there is no CI, say that the merge has no automatic check and suggest creating it in the first block. Until then, run the full check right before the merge.
