# Standard setup

Ready-made choices, taken from a real product built with this workflow by one engineer.

## Ask only this

Skip what the repo, the docs or the conversation already answer.

1. Who approves, and which areas they know less.
2. The language for conversation and docs, and the one for code.
3. The sensitive areas. Suggest them from the product and the code.
4. The two or three rules the product must never break.

The code architecture (step 4 of the skill) and the review lenses (item 6 of step 5) are also asked.

## Choices

| Subject | Standard |
| --- | --- |
| Mode | copilot; autonomous per feature, with `/waystone:implement autonomous` |
| Parallel agents | 3, and up to 5 if the user wants |
| Reserved to the approver | new technology or library, global state, product scope, visual direction |
| Lenses | the five core ones; `react` if the project uses React; `ui` if it has screens |
| Reviewers | `one` |
| Closing a feature does | push, pull request and merge with CI green |
| Branches | `{id}-{name}` for a feature, with `number` as the id unless the repo uses ticket codes; `fix/{name}` for a small fix; always from the remote base branch |
| Share drafts | `no` |
| Docs folder | `docs/`, unless it is already used for something else, such as a published site |
| Commands | the ones found in the repo |
| Code architecture | recommended for the project, with rigor `guided` unless the project or the user points to another. A rule a machine can check becomes lint or a test |
| Browser tests, if the project has them | the central paths, login and separation between customers, up to five new ones per feature. Variations go in faster tests |
| Pattern tasks | the first module and the first screen stop for approval, and their paths go to the rules file |

If there is no CI, say that the merge has no automatic check and suggest creating it in the first feature. Until then, run the full check right before the merge.
