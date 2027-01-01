# Waystone

Read by the Waystone skills, agents and push guard. Change it with `/waystone:setup <topic>`. Antigravity lists the same commands and agents without the `waystone:` prefix.

## People and language

- **Approver:** <name>
- **Knows less about:** <area, or none>
- **Conversation and docs:** <language>
- **Code:** <language>

## Mode

- **Default:** <copilot | autonomous>
- **Reserved to the approver in any mode:** new technology or library, product scope, visual direction

## Sensitive areas

- <area>: <what must never happen>

## Commands

- **Affected tests:** `<command>`
- **Full check:** `<command>`
- **Run the app:** `<command, and how to use throwaway data>`
- **Not in CI, run before the pull request:** <command, or none>

## Git

- **Base branch:** `origin/main`
- **Protected branches:** `main`
- **Block branch:** `b<n>-<name>`; small fix: `fix/<name>`
- **"You can close it" authorizes:** <push | push and pull request | push, pull request and merge with CI green>

## Paths

- **Rules:** `.waystone/rules/`
- **State:** `docs/state.md`
- **Decisions:** `docs/decisions.md`
- **Debts:** `docs/debts.md`
- **Topics:** `docs/topics/`
- **Blocks:** `docs/blocks/`
- **Roadmap:** <path, or none>
- **Product context:** <path, or none>

## Lenses

- **Core:** behavior, bugs, security, code
- **Extra:** <name, file in `.waystone/lenses/` and when it applies, or none>
