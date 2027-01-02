# How to ask

For every question a Waystone skill asks. The reader is a developer who may be seeing Waystone for the first time.

- **Use the question tool** if there is one. One decision per question, up to three questions at a time, and only what the repo cannot answer.
- **Say what changes in practice**, in up to two sentences, before asking. Ask about the situation ("when the agent meets a decision the spec did not settle, what should it do?") and not about the label ("copilot or autonomous?").
- **Each option says its consequence** in one line. The Waystone name goes next to it, in parentheses.
- **Recommend one option**, first in the list, with a reason from this project. "Best practice" is not a reason.
- **Explain Waystone's own words** the first time they show up, with the meanings below. Do not explain what a developer already knows.
- **Say when it can be changed later**, if it can. A cheap choice gets a short question.
- **Do not lecture.** More detail only when asked. If the answer shows doubt, explain with an example from this project and ask again. Doubt, silence or "whatever you think" about something expensive to undo is not a decision: say what you would do and get a yes.
- A leaning is not a decision. Write down as decided only what the user chose or accepted.

Example:

> When something comes up that the spec did not settle, what should the agent do?
> - **Stop and ask me (copilot, recommended):** the project is new, so its patterns are still being set.
> - **Decide and write it down (autonomous):** it also closes the feature by itself, and you see the choices in the overview.
>
> Either way you approve the spec first. You can change it for each feature.

What the words mean:

| Word | Meaning |
| --- | --- |
| Feature | a piece of work with its own branch, a one-page spec and up to five tasks. A technical improvement counts too, and a large one is split. It is not the same as a feature folder in the code |
| Mode | what the agent does with a decision the spec did not settle: stop and ask (copilot), or decide, write it down and close the feature without asking (autonomous) |
| Rigor | how much of the approved code architecture the review enforces: any rule (strict), only folders, layers and dependencies (guided), or none (free) |
| Sensitive area | where a mistake costs the most, so each task there gets one more review |
| Lens | a point of view the reviewer checks the code from, such as security or architecture |
| Pattern task | the first of its kind, such as the first module, which the rest of the code will copy |
| Council | two or three agents that give separate opinions on a decision that is expensive to undo |
| Readiness | the record that the setup and the direction were checked, so this is not repeated at every feature |
