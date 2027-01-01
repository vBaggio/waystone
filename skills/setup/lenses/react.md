# React lens

For the reviewer. Skip what lint already catches. If this conflicts with the project's rules, the rules win. Check library questions in the documentation of the version in `package.json`, not from memory.

## Data from the API

- **Incomplete key:** the query uses status and search, but the cache key has only the status. The screen shows another search's result.
- **Change without invalidation:** a record is created, and a list or a count stays old. Check every screen that shows that data, in other features too.
- **Late response:** is the abort signal passed to the HTTP client? Without it, the response for "pad" can arrive after the one for "paddle".
- **Flickering list:** when the search changes, the previous list stays until the new one arrives, with a sign that it is updating.
- **Error that hides data:** the refresh failed, but the previous data still exists. Does the screen check for data before the error?
- **Copy:** `useState` started with API data stays still when the data changes. The exception is an edit form, which starts from the data and does not follow it.
- **Partial update:** is only what changed sent? An unchanged field sent as null erases data.

## State and effects

- Can it be calculated during render? Then it is neither state nor an effect.
- Is it the answer to a click? Then it belongs in the click handler, not in an effect watching a variable.
- Does an effect that subscribes to something unsubscribe on the way out?
- What runs once per page load stays outside components. In development, React mounts everything twice on purpose.
- A new value that depends on the previous one uses the function form: `setX((current) => ...)`.
- `sort`, `reverse` and `splice` change the original list, which can be the cached one. Use `toSorted`, `toReversed` and `toSpliced`.
- Does a component that now shows another record start from zero? A `key` with the id keeps one record's form from appearing in another.

## Components and types

- Props that exclude each other, such as `editing` and `creating`, become two components or a union type.
- Does a hand-written type match the API field by field, including what can be null? Open both.
- Does a `switch` over a status break the build when a new value appears?

## Do not ask for

`useMemo`, `memo`, `useTransition`, virtual lists or lazy loading without measured slowness.

---

Based on ideas from `vercel-labs/agent-skills` (react-best-practices and composition-patterns, MIT) and `deckardger/tanstack-agent-skills` (MIT). It is not a copy and does not update itself.
