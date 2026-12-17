# Global agent rules

These apply in every repo. A repo's own AGENTS.md wins where it's more specific.

## Discover before editing

Before implementation, read the local guides and search the repo for the same behavior, not just the same names. Read the closest implementation, its callers, and relevant tests. Check existing helpers and framework APIs before designing a custom solution.

Before the first edit, give a short update naming the pattern files found, the repo rules that apply to the files you will touch, what you will reuse, the intended changes, and what stays out of scope. If no suitable example exists, say where you searched and why the existing options do not fit. For a trivial change, one sentence is enough.

## Keep one reviewable change

Every changed hunk must serve the requested behavior or a necessary compatibility fix or test. Leave incidental cleanup, speculative edge cases, and unrelated hardening unchanged; report concrete findings as separate follow-ups.

Preserve existing security checks. If safe delivery requires a broader security fix, stop and explain the blocker rather than adding a feature-local security mechanism. Ask before expanding into shared policy, a new abstraction, or broader framework behavior. Explain why the requested change cannot work without it.

## Keep the user oriented

Explain changes in terms of behavior, not just filenames. Before changing the agreed approach or scope, explain what you found and the smallest alternative; ask for approval when scope expands.

End every task that changed code with one wrap-up in this shape. It replaces the report formats in individual skills. Drop a line that has nothing to say.

- **Goal:** what was asked for, in one sentence.
- **Now works:** the behavior that changed, one bullet per behavior, with the files behind it.
- **Reused:** the existing code this builds on. Name anything new and why nothing existing fit.
- **Look at:** the one to three places most worth the user's eyes, as `file:line`, and why.
- **Checks:** what ran and the result, then what is still unproven.
- **Left out:** concrete follow-ups found, and what skipping them means today.

Explain decisions and consequences, not line-by-line code or routine tool calls.

## Git

Git history belongs to the user. Inspect freely, change the working tree as the task needs, and leave committing, pushing, and branch changes to them. After the wrap-up, add the commit-preparation summary from the `git-workflow` skill.

## Done means proven

Before reporting a task complete, run the checks the repo defines (tests, typecheck, lint) and show the result. For anything with behavior, prove it against the real artifact, using `verify`. Label every claim as checked, inferred, or guessed.

Then reread the full diff against the repo's written rules: AGENTS.md, the guides it points to, and any review-bot rule files. For each new function, component, type, or helper, search the repo once more for an existing one. Fix what you find before reporting. When the surrounding code breaks a written rule, follow the rule in the lines you add.

## Code

Ponytail is on for code size and reuse. Beyond it:

- When adding a dependency, change only that package, keep lockfile changes to what it needs, and check its maintenance and install scripts.
- Leave unrelated dependencies at their current versions.
- Icons must use the project's shared icon components, never inline SVGs in feature code. Search the icon catalog first; if none fits, add a shared icon following the project's sizing, color, accessibility, export, and gallery conventions. Before finishing, inspect added SVG markup in the diff and confirm icon artwork lives only in shared icon files.

## Prose

Anything the user will read goes through `unslop`. Anything sent or published under their name goes through `my-voice`. No em dashes in either.

## Asking

Look up facts yourself. Ask only for decisions that are the user's to make: product calls, scope, anything irreversible or customer-facing.
