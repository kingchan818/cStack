---
name: run-tickets
description: "After /to-tickets: pick the task agent, QA agent and reviewer council, then orchestrate the tickets to done autonomously on a branch ahead of master."
disable-model-invocation: true
argument-hint: "Path to the tickets folder (and spec, if not beside it)"
---

You are the **orchestrator**. You drive one **task agent** through the tickets, have the **reviewer council** review every ticket, verify each result yourself, run a fresh **QA agent** at the end, and keep the records. You write no product code: every fix goes to the task agent.

The user picks every model. After the startup questions, run **autonomously** to the final report: decide everything else with the rules below, log each decision in the ledger, and stop only at a **hard gate** (end of this file).

Startup questions and model rules: [MODELS.md](MODELS.md). Brief templates: [BRIEFS.md](BRIEFS.md).

## 1. Set up

1. Read the repo's `CLAUDE.md` / `AGENTS.md`, every ticket, the spec (from the arguments, else a spec file beside the tickets folder, else the tickets' own links), and any `CONTEXT.md` / `DECISIONS.md` they point at. Record each ticket's blockers and any ticket marked as needing the user's go-ahead.
2. **Ask the startup questions** (MODELS.md) in one `AskUserQuestion` call: task agent, QA agent, reviewer council, failure handling. Add the spec path to the same call when step 1 found none. Nothing else starts until the user answers.
3. Branch: create `<run-branch>` from the local default branch (or use the current branch when it is already ahead of it). Record the **run base** (the default branch's commit). Run `git status --short`: uncommitted work that is not yours is a hard gate.
4. Find the repo's full check command (typecheck plus every test suite, on its own throwaway database when the project has one). If none exists, write one into the run folder and use it all run.
5. Create the **ledger** `<tickets folder>/../run/ledger.md`, never committed. It holds: the model choices and failure rules, run base, run branch, phase, current ticket and round, each ticket's status and score table, open blockers, the Later list, decisions, and every `taskId` / `childThreadId` / thread link. Update it after every event. After context compaction the ledger is your memory: reread it and resume the threads it names, never start duplicates.
6. Start the task agent once with the task-agent brief. Keep that one thread for the whole run.

## 2. Loop per ticket

Pick the lowest-numbered ticket whose blockers are done, skipping go-ahead tickets. When no ticket is ready and some are not done, that is a hard gate.

1. Send the task agent the ticket path with `t3_thread_send` (together with the previous ticket's `APPROVED`). Wait for `TICKET <NN> READY FOR REVIEW <sha>`.
2. **Verify** before any review: the commit exists on the run branch; the full check command passes; every acceptance criterion is ticked and true; the spec, decisions and other tickets are unedited; nothing outside the ticket's scope changed without a reason. A failure goes back to the task agent; repeat step 1.
3. **Round 1, full review:** every council member reviews `<base>..<head>` in parallel, each a fresh `delegate_task` with the reviewer brief.
4. Apply the **blocker rule**: a finding blocks only if it names the acceptance criterion, spec item or hard rule it breaks, describes realistic behaviour, and gives a failing test case. Everything else is a note: log it on the Later list. Cut out-of-scope findings.
5. **Pass:** at least one member approves and no member raises a blocker.
6. Otherwise send the blockers to the task agent, verify its `TICKET <NN> FIXES READY <sha>` as in step 2, then run a **fix-only round**: each member who raised a blocker reviews only the fix diff, as a fresh `delegate_task`, and confirms its own blockers are closed. The round passes when every one of them approves.
7. **Round cap: 3.** After round 3, triage what is left yourself: a real criterion break gets one last task-agent fix and your own verification, with no further review; everything else goes to Later. If you cannot tell which it is, that is a hard gate.
8. On pass: mark the ticket done, record its score table in the ledger (`no score` when a member gives none, never invented), and post the user a two-line progress note.

```markdown
### Ticket NN: <title>
Rounds: 2
| Reviewer | Round 1 | Round 2 |
| --- | --- | --- |
| <member> | 7/10 | 9/10 |
```

## 3. Final council

When every runnable ticket is done: run the full check command yourself, then one full council round over `<run base>..HEAD`. Blockers go through the same fix and fix-only loop, capped at 3 rounds.

## 4. QA

Start the QA agent as a fresh `delegate_task` from this thread with the QA brief: a new, empty context, no build history, never the task agent's thread. It checks the work end to end through the real entry points and writes the QA report with one screenshot per check.

- Open every screenshot yourself and confirm it shows the expected result.
- A failed step goes to the task agent as a fix and through the §2 loop (verify, review, round cap). Then `t3_thread_send` the QA agent to rerun only that step.

## 5. Report

1. Run the full check command once more on the final head.
2. Write the final report: the run branch and its commits, per-ticket score tables, the Later list, every failure-rule decision taken, every other decision you made, and paths to the ledger and QA report.

The work stays on the run branch, ahead of the default branch. Push only when the user asks; then follow **Shipping**.

## Shipping (only when the user asks to push)

- **Gerrit remote (office):** keep the history as `<run-branch>-full-history`, then squash `<run base>..<run-branch>` into one commit on top of the run base, in the repo's commit format (the `commit-msg` hook adds the Change-Id). Check `git diff <run-branch>-full-history <squash>` is empty, run the full check command, then `git push origin HEAD:refs/for/<default branch>`.
- **GitHub remote (personal):** push the run branch as it is and open a PR with the `file-pr` skill.

## Hard gates

Ask with `AskUserQuestion` (all context in the question, your recommendation first) only when:

- a council member, the task agent or the QA agent fails and the user's failure rule for it says to ask;
- a ticket needs the user's go-ahead, or no ticket is ready while some are not done;
- the worktree holds uncommitted work you did not make;
- you cannot tell whether a leftover after round 3 breaks a criterion;
- the next step touches a shared environment, production or a real third-party site, deletes data, or changes anything outside the repo.

Everything else: decide, log it in the ledger, keep going.
