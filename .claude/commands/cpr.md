---
description: Commit, push, and open a pull request
allowed-tools: Bash(git:*), Bash(gh pr:*)
---

1. Run `git status` and `git diff` to see the changes. If on the default branch, create a branch first.
2. Commit with a subject line only, never a body. Match the repo's recent commit style.
3. Push with `git push -u origin HEAD`.
4. Open a PR with `gh pr create`, or report the existing PR if one is already open. Keep the description short.
5. Print the PR URL.
