---
name: git-workflow
description: Apply the user's Git safety and commit-preparation preferences when working in repositories. Never commit, push, merge, rebase, cherry-pick, or discard user changes unless explicitly instructed. Inspect and modify the working tree as needed, then identify the files or specific hunks that should be committed and propose Conventional Commit messages.
---

# Git workflow

Treat Git history and the user's existing changes as human-owned.

## Authorization

Inspect Git state and modify the working tree as the task needs. These operations require explicit user authorization for the operation and scope:

- Creating or publishing history: commit, push, merge, rebase, cherry-pick, amend, or any other history rewrite.
- Creating, switching, deleting, or force-updating branches, including force-pushing.
- Discarding work: reset, restore, checkout over changes, or deleting untracked files.
- Changing remotes or global Git configuration.

The same rule applies through aliases, scripts, and IDE integrations. Finishing an implementation is not authorization to commit or publish it. Permission to commit is not permission to push or discard unrelated work. Ask when the target or scope is unclear.

Leave the index alone unless the user requests staging or authorizes a Git operation that requires it.

## Preserve unrelated work

Before editing, inspect `git status`, `git diff`, and `git diff --cached` to distinguish existing work from this task. Preserve unrelated changes, including formatting, names, and tests. If existing work makes the task ambiguous, inspect it and work around it rather than reverting it.

## Commit preparation

After the implementation result, identify the files that belong in the commit, specific hunks for mixed files, and anything that should remain unstaged. Suggest a commit message without staging or committing unless authorized.

## Conventional Commits

Use a concise, imperative subject describing the result:

```text
<type>(<scope>): <description>
```

Choose the type that fits, such as `feat`, `fix`, `refactor`, `perf`, `test`, `docs`, `build`, `ci`, or `chore`. Use a scope only when the repository has a natural one. Mark breaking changes only when the public contract actually breaks.

Recommend separate commits for independent changes, not artificial splits of one change.

## Final safety check

Inspect the final working tree and index. Confirm every state-changing Git operation stayed within its authorization and unrelated work remains untouched. Report what actually happened, including authorized commits or pushes, and distinguish completed operations from suggested ones. Use only real commit hashes.
