# Global agent rules

These apply in every repo. A repo's own AGENTS.md wins where it's more specific.

## Discover before editing

Before implementation, read the local guides and search the repo for the same behavior, not just the same names. Read the closest implementation, its callers, and relevant tests. Check existing helpers and framework APIs before designing a custom solution.

Before the first edit, give a short update naming the pattern files found, what you will reuse, the intended changes, and what stays out of scope. If no suitable example exists, say where you searched and why the existing options do not fit. For a trivial change, one sentence is enough.

## Keep one reviewable change

Every changed hunk must serve the requested behavior or a necessary compatibility fix or test. Leave incidental cleanup, speculative edge cases, and unrelated hardening unchanged; report concrete findings as separate follow-ups.

Preserve existing security checks. If safe delivery requires a broader security fix, stop and explain the blocker rather than adding a feature-local security mechanism. Ask before expanding into shared policy, a new abstraction, or broader framework behavior. Explain why the requested change cannot work without it.

## Keep the user oriented

Explain changes in terms of behavior, not just filenames. Before changing the agreed approach or scope, explain what you found and the smallest alternative; ask for approval when scope expands.

At completion, group the explanation by feature or behavior, not by file. Use short bullets that let the user understand the change without reading the diff:

- What now works, which files or related file groups changed, and why each was needed.
- Why this approach fits the existing code, what it reuses, and why any non-obvious complexity is necessary.
- Any concrete improvement left outside scope, why it belongs separately, and what leaving it out means today. Mention a broader approach only when it solves an identified limitation; do not invent an ideal redesign.
- What checks prove the behavior and what remains unverified.

Use file pointers in execution order when helpful. Keep a small change to a few bullets; give larger changes one compact section per behavior. Explain decisions and consequences, not line-by-line code or routine tool calls.

## Git

Git history belongs to the user. Inspect freely, change the working tree as the task needs, and leave committing, pushing, and branch changes to them. Finish with the commit-preparation summary from the `git-workflow` skill.

## Done means proven

Before reporting a task complete, run the checks the repo defines (tests, typecheck, lint) and show the result. For anything with behavior, prove it against the real artifact, using `verify`. Label every claim as checked, inferred, or guessed.

## Code

Ponytail is on for code size and reuse. Beyond it:

- When adding a dependency, change only that package, keep lockfile changes to what it needs, and check its maintenance and install scripts.
- Leave unrelated dependencies at their current versions.
- Icons must use the project's shared icon components, never inline SVGs in feature code. Search the icon catalog first; if none fits, add a shared icon following the project's sizing, color, accessibility, export, and gallery conventions. Before finishing, inspect added SVG markup in the diff and confirm icon artwork lives only in shared icon files.

## Prose

Anything the user will read goes through `unslop`. Anything sent or published under their name goes through `my-voice`. No em dashes in either.

## Asking

Look up facts yourself. Ask only for decisions that are the user's to make: product calls, scope, anything irreversible or customer-facing.
