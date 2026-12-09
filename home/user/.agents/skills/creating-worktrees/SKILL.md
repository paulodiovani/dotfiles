---
name: creating-worktrees
description: Use when the user explicitly asks to create, add, open, or spin up a git worktree — for a new branch, an existing branch, or a ticket key (`PROJ-1234`) — including when that request is one step of a larger instruction such as "create a worktree for PROJ-1234 and start an agent there". Covers the sibling path rule, branch naming, and passing the new directory on to later steps. Never use it to decide on your own that a worktree would help.
---

# Creating Worktrees

## Two hard rules

1. **Only on an explicit request.** The user decides when a worktree exists. A task that would merely *benefit* from a second checkout (compare a commit, run a baseline) uses `git show <rev>:<path>` or `git diff <rev> -- <path>` instead. If you believe a worktree is needed, say so and stop.
2. **Never remove a worktree.** The user prunes worktrees by hand. Do not run `git worktree remove`, `git worktree prune`, or `wt remove`, even for a worktree you just created by mistake — report it instead.

## The path

The worktree is a sibling of the main repo root: `<repo-root>--<branch>`, with `/` in the branch replaced by `-`.

- `my-app` + `chore/update-deps` → `../my-app--chore-update-deps`
- `my-app` + `PROJ-1234-add-csv-export` → `../my-app--PROJ-1234-add-csv-export`

Get the main repo root with `git -C <repo> rev-parse --path-format=absolute --git-common-dir` and drop the trailing `/.git`. Do not use `--show-toplevel`: inside a linked worktree it gives that worktree, and the name doubles (`repo--feat-a--feat-b`).

Use the absolute path in every command. Never `cd`.

## The command

Check first: `git -C <repo> worktree list`. If the branch is already checked out in a worktree, create nothing — report and reuse that path.

New branch, from the current `HEAD`:

```bash
git -C <repo> worktree add -b <branch> <path>
```

New branch from a named base (fetch first when the base is remote):

```bash
git -C <repo> fetch origin && git -C <repo> worktree add -b <branch> <path> origin/main
```

Existing branch, local or remote (git creates the local tracking branch from `origin/<branch>` when only the remote exists):

```bash
git -C <repo> fetch origin && git -C <repo> worktree add <path> <branch>
```

`git worktree add` runs the repo's `post-checkout` hook, which copies local config (`.env`, `CLAUDE.local.md`, …) and can run install steps. This can take several minutes: give the Bash call a long timeout (600000 ms).

**The path is the result of the skill: remember it** and use it for everything that follows — the working directory of a new agent or terminal window, `git -C <path>`, `pnpm --dir <path>`, file paths you read or edit.

## Branch name

Use the exact name when the user gives one. Otherwise build it:

| Input | Branch | Example |
|---|---|---|
| Ticket key | `<KEY>-<purpose>` | `PROJ-1234-add-csv-export` |
| No ticket | `<type>/<purpose>` | `chore/update-deps` |

- The key stays uppercase (`PROJ-1234`).
- `<type>` is `bugfix` when the work fixes broken behaviour, `feature` when it adds user-facing behaviour, `chore` for everything else (deps, tooling, docs, refactors).
- `<purpose>` is two to five kebab-case words, an infinitive verb first, that say what the branch is for: `fix-login-redirect`, `add-dark-mode`, `bump-test-deps`. Derive it from the user's words; when the user gives only a ticket key, read the ticket summary from the issue tracker and condense it. Ask only when neither source says what the work is.

## When the request has more steps

Create the worktree yourself first, and wait until the command returns (the hook has finished). Then run the remaining steps with the worktree path. Anything that starts there (an agent, a shell, a server) gets the path as its working directory.

Finish by reporting the branch, the base it started from, and the worktree path.
