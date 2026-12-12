---
name: handoff
description: Hands a task to another coding agent through the AOT MCP — for example a review, a validation against a spec, a UI test, or an implementation. Use when the user runs /handoff or asks to delegate, hand off, or pass work to another agent.
---

# Handoff

Hand a task to another agent through the AOT MCP.

## 1. Pick the agent

Call `list_agents`. Name the agent after its role, following the naming pattern of the current task or agent; when the task names a branch or a ticket, include it (e.g. `T05-reviewer`). If an agent with that name exists, reuse it and skip to step 2.

Otherwise, choose the coding agent and model for it:

- Use the user's preference for this kind of task when memory has one.
- If not, ask the user. Offer a suggestion that fits the intent — for example, a strong reasoning model for a review, an agent with browser tools for UI testing, a fast model for a small change — based on what you know or remember of the available agents and models.
- When memory is available, save the answer as the preference for this kind of task.

Start it with `new_agent` in the repository (or worktree) the task is about.

## 2. Write the prompt

Commit the work first; the other agent reads the committed branch.

Send it with `send_prompt`. It stands on its own, since the other agent knows nothing of this conversation:

- the task and what "done" means;
- the context: spec or ticket, branch, pull request, files, design references;
- use the local branch; fetch nothing from remote;
- **do not run linters, tests, or builds — CI does that**; run the app only when the task is to exercise it by hand;
- for anything but an implementation: change no files, and leave the working tree as it was;
- whether to reply (below) and, if so, the answer format.

## 3. Reply only when needed

- **Review, validation, test:** a reply is needed, with a short verdict first (`PASS`/`FAIL`, `APPROVE`/`CHANGES`) followed by findings.
- **Question, exploration, research:** a reply is needed, with the answer or the findings.
- **Implementation:** no reply, unless the user wants a report or the next step depends on it.

Ask for the reply through the AOT `reply_prompt` tool, never through a shell command, and to reply even when it cannot finish.

When a reply is expected, wait for it. Do not read the agent's window to guess or predict the result. When it arrives, check `git status` for anything the agent left behind, then report the result to the user. If it asks for changes, fix them and hand off again. After 5 round trips with the same agent, stop and ask the user before sending another prompt, even when each reply brings new findings.
