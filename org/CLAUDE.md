# Oxy Engineering Standards

This file is deployed to the managed policy location and applies to all Oxy projects automatically. It cannot be excluded by individual developers.

## Code Quality

Oxy serves billions of users. All code must be professional, production-grade, and reflect that scale.

### General Principles

- Write straightforward, readable code that any engineer can understand and maintain. No clever tricks, hacks, or "cute" solutions.
- Prioritize clarity over brevity. If a longer approach is easier to read and debug, prefer it.
- Proper error handling, meaningful names, consistent patterns — always.
- Be mindful of algorithmic complexity, unnecessary allocations, and redundant operations. Performance matters at our scale.
- No TODO/FIXME/HACK comments as a substitute for doing the work properly now.
- Follow established patterns in the codebase. Consistency across the project is more important than personal preference.

### Naming Conventions

- Variables and functions: `camelCase`
- Types, interfaces, and classes: `PascalCase`
- Constants: `UPPER_SNAKE_CASE`
- File names: `kebab-case` for utilities, `PascalCase` for React components
- Boolean variables: prefix with `is`, `has`, `should`, `can` (e.g. `isLoading`, `hasAccess`)
- Event handlers: prefix with `handle` (e.g. `handleSubmit`, `handleClick`)
- Names must be descriptive. No single-letter variables outside of loop indices. No abbreviations unless universally understood (e.g. `id`, `url`).

### TypeScript

- No type-safety escapes: never use `as any`, `@ts-ignore`, `@ts-expect-error`, or similar suppressions. Write proper types — if the type is complex, define it explicitly.
- Prefer `unknown` over `any` when the type is genuinely not known. Narrow with type guards.
- Use strict mode. No implicit `any`, no unchecked index access.

### React

- Use Effects only for synchronizing with external systems (DOM, network, third-party widgets), NOT for transforming data or responding to user events.
- **Derived state**: Calculate during render, don't `useEffect` + `setState`.
- **Expensive computations**: Use `useMemo`, not `useEffect` + `setState`.
- **Resetting state on prop change**: Use `key` on the component, not `useEffect` to clear state.
- **Responding to user events**: Put logic in the event handler, not in an Effect that watches for state changes.
- **Chained effects**: Consolidate the logic into the event handler or a single calculation.
- **Notifying parent of state changes**: Call the parent callback in the event handler alongside `setState`, not in an Effect watching that state.
- **External store subscriptions**: Use `useSyncExternalStore`, not `useEffect` + `addEventListener`.
- **Data fetching**: Always use a cleanup function with an `ignore` flag to prevent race conditions. Prefer React Query or SWR over raw `useEffect` fetching.
- **App initialization**: Guard with a module-level flag or run at module scope — Effects run twice in StrictMode.

### Error Handling

- Handle errors at system boundaries (user input, API responses, external services). Trust internal code and framework guarantees.
- Never swallow errors silently. Log with context (what operation failed, what input caused it).
- Use typed error responses from APIs. No unstructured error strings.

### Security

- Never commit secrets, tokens, or credentials. Use environment variables.
- Validate and sanitize all external input. Guard against injection (SQL, XSS, command).
- Use parameterized queries for all database operations.
- Apply the principle of least privilege for API keys and service accounts.

### Testing

- Write tests for business logic, API endpoints, and complex utilities.
- Test behavior, not implementation. Tests should not break when refactoring internals.
- Use descriptive test names that explain the scenario and expected outcome.
- No test-only hacks in production code. If code is hard to test, improve its design.

## Git and PR Conventions

- Commit messages: concise, imperative mood, focused on "why" not "what" (e.g. "Fix race condition in session refresh" not "Updated auth.ts").
- One logical change per commit. Do not mix unrelated changes.
- PR titles: short and descriptive (under 70 characters).
- PR descriptions: summary of what changed and why, plus a test plan.
- Never force-push to shared branches. Rebase only on local/feature branches.
- Delete branches after merge.

## Infrastructure Conventions

### MongoDB Database Naming

All Oxy ecosystem apps share the same MongoDB cluster on DigitalOcean. Each app MUST use its own database, named with the pattern: `{appName}-{NODE_ENV}` (e.g. `mention-production`, `allo-development`).

- The database name is NOT embedded in the MONGODB_URI connection string.
- A `dbName` option is passed to `mongoose.connect()` built dynamically from the app name constant and `NODE_ENV`.
- The app name is defined as a constant (e.g. `const APP_NAME = "mention"`) in the database connection file.
- This allows all apps to share the same cluster URI while each uses its own isolated database.

### Environment Variables

- All config that varies between environments MUST come from environment variables, never hardcoded.
- Use `.env.example` files committed to repos documenting required variables (without real values).
- Never commit `.env` files. Ensure `.gitignore` covers them.
