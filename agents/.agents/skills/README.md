# Skills

Shared by every agent through `~/.agents/skills` (stowed from this package). Claude Code doesn't read that folder, so `./install claude` links each skill into `~/.claude/skills` and `AGENTS.md` to `~/.claude/CLAUDE.md`. Run it again after adding or removing a skill.

The ponytail plugin covers code size, reuse, dependencies, `/ponytail-review`, and `/ponytail-audit`, so nothing here duplicates those. Opencode installs it from `opencode.jsonc`. `./install claude` installs it for Claude Code.

| Skill                | Fires                     | For                                                         |
| -------------------- | ------------------------- | ----------------------------------------------------------- |
| `typescript`         | auto                      | type modeling, boundaries, escape hatches                   |
| `react`              | auto                      | Effects, state ownership, memoization, component APIs, a11y |
| `comments`           | auto                      | when a comment earns its place                              |
| `unslop`             | auto                      | prose without AI tells                                      |
| `git-workflow`       | auto                      | explicit Git authorization, commit-preparation summary      |
| `diagnose`           | auto                      | hard bugs and perf regressions                              |
| `tdd`                | auto                      | test-first, agreed seams                                    |
| `verify`             | auto                      | proving work before calling it done                         |
| `grill`              | auto                      | stress-testing a plan in rounds                             |
| `spec`               | auto                      | spec file plus implementation brief                         |
| `prototype`          | auto                      | throwaway UI variants or logic demos                        |
| `writing-for-agents` | auto                      | editing skills and AGENTS.md                                |
| `client-estimate`    | auto                      | scoping and pricing client work                             |
| `my-voice`           | auto                      | emails and copy sent as the user                            |
| `spec-review`        | `/spec-review`            | diff versus spec                                            |
| `handoff`            | `/handoff`                | pass a session to a fresh agent                             |
| `correct`            | `/correct`                | turn repeated mistakes and PR comments into checks          |
| `impeccable`         | auto, `/impeccable <cmd>` | frontend design, critique, polish, design systems           |

Review a change with `/ponytail-review` for quality and `/spec-review` for scope.

## Source reviews

These are comparison baselines, not installation pins or wholesale syncs. Each review covers selected relevant skills. For the next review, compare against these revisions and append the new date, revision, and adoption decision.

| Reviewed | Source snapshot | Adopted or deferred |
| --- | --- | --- |
| 2026-12-17 | Matt Pocock, [`61703f8`](https://github.com/mattpocock/skills/commit/61703f8f71d668e40369940cc95e0d758d02e67b) | Adopted mock-drift checks in `tdd`, timestamps and stale-state warnings in `handoff`, completed fact-finding in `grill`, and checks for unwired or broken enforcement in `correct`. |
| 2026-12-17 | Lauren Tan's pstack, [`aa9d1df`](https://github.com/cursor/plugins/commit/aa9d1dfec8a1e0a24e6cd71fb4f85d8ce66e75cb) | No new text imported. Local skills already cover much of the guidance. Deferred `no-prose`, its evaluation workflow, and `reframe`. |

The later Git authorization, test safety, React cleanup, spec readiness, review-base, and prototype-verification fixes came from a local audit, not upstream imports. Ponytail, Impeccable, and Rex were not reviewed in this pass.

## Credits

Adapted from MIT-licensed work by Matt Pocock ([mattpocock/skills](https://github.com/mattpocock/skills)), Lauren Tan ([pstack](https://github.com/cursor/plugins/tree/main/pstack)), and Dietrich Gebert ([ponytail](https://github.com/DietrichGebert/ponytail)).
`impeccable` is vendored unchanged from [Impeccable](https://github.com/pbakaus/impeccable) by Paul Bakaus (Apache-2.0) — not committed; copy `.agents/skills/impeccable` from that repo to install or update it. `rex` is managed by `rex skill setup` / `rex skill remove`.
