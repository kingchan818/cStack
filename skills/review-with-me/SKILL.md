---
name: review-with-me
description: "Let a user-selected council pick the code a human should read, then walk through one decision at a time. List suspected bugs separately. Use for 'review with me', 'let’s review together', 'pair review', 'walk me through this diff', 'guide me through this PR', or 'resume our review'. Leave standalone council requests and ordinary code reviews to their own workflows."
---

# Review with me

Give the human a reading list they can open in their diff viewer. Ask every reviewer **“If every change worked exactly as designed, which lines would you still want the human to read in 15 minutes, and why?”** The human makes the final decision.

Keep the project read-only. Only the facilitator writes local review notes. Never edit code, change Git state, post comments, update a PR, or run the standalone council’s automatic fix and scoring loop during a guided review. Questions, suggested replacements and approvals are review feedback. Begin implementation separately only when the user explicitly asks for fixes.

## Start or resume

For **resume**, open the matching notes first. Restore the current item and any interrupted discussion. Check whether the comparison changed. Flag affected decisions as stale and offer a focused look at the delta. Never silently carry approval across changed behavior or restart the council on resume.

For a **new review**, establish the exact comparison. Show the repository, branch or PR, base and head revisions, and whether staged, unstaged or untracked files are included. If the scope is ambiguous, ask which comparison the user wants. Pin the same comparison for all reviewers. For local edits, fingerprint the included changes and check again before combining reports. Keep results from different snapshots separate.

## Let the user pick the council

- Discover available providers, models and supported effort levels. In T3 use `orchestrator_capabilities` once per thread, refreshing on an error or provider change.
- Like `run-tickets`, offer one multi-select for **1–4 reviewers**. Label each option with provider, model and effort. List available previous choices first without preselecting them. If there is no multi-select, offer a numbered list and accept numbers or names in chat.
- Honor explicit choices in the request. For “review with me using Astra xhigh and Opus high”, skip the picker if both resolve unambiguously. Ask only for missing choices. Never substitute a model or change effort silently. If delegation is unavailable, say so and offer a solo walkthrough.
- Wait for selection before dispatch. Use fresh read-only reviewers in parallel, with the selected settings. Follow the host’s delegation rules. When using T3 `delegate_task`, set role `review`. Give each the same scope, constraints and relevant requirements. Keep private data out of briefs.

## Have the council choose the code

1. **Nominate independently.** Give reviewers the pinned diff, requirements and settled domain constraints. Leave previous bug lists and verdicts out of the selection brief. Each reviewer examines the full comparison and ranks specific functions or hunks by the decisions they encode. Ask for the exact location, before and after, affected callers and the judgment needed. Have reviewers return any defects or suspicions separately, after their nominations. No fixes or nested delegation.
2. **Agree on the reading order.** Merge overlapping nominations. Share only the proposed code locations and decision rationales for one focused discussion of priorities and omissions. In T3 use fresh review delegates for this exchange. With one reviewer, challenge the choices yourself. Preserve material dissent and identify missing reviewers. No second full scan.
3. **Check the selection.** Favor intentional changes to contracts, business rules, ownership of data, irreversible actions and user-visible defaults. Include decisions even when tests pass. For each pick, remove the bug claim mentally. If no human decision remains, move it to the bug list. Neither bug count nor suspected severity sets the reading order.

## Verify findings before reporting

Automatically read and apply [verify-findings](../verify-findings/SKILL.md) to every suspected defect, including facilitator findings. Start after independent nominations, alongside the priority discussion when possible. Keep bug evidence out of ranking briefs. No raw reviewer verdicts in progress updates. If the companion is unavailable, disclose the gap and mark claims pending.

Show the reading list and begin the walkthrough while verification runs. If needed, give a pending count and deliver verified bug notes together at the next natural pause without losing the current decision. On resume, restore claim IDs, evidence and round counts before continuing.

## Show two separate lists in chat

**Code to review** comes first. Show up to five ranked entries per batch. Each links to the changed function or hunk, names the commit or PR when useful, summarizes the behavior change and says what the human should decide. Identify what they can skim. Keep tests and mechanical churn in supporting notes unless the user asks. Count any remaining critical decisions and retain them for later. Never pad the list.

**Bug notes** follow the reading list. Show each distinct concern briefly in chat, including speculative bugs. Group confirmed and speculative items separately. Keep the full evidence in the notes. These items never consume a reading slot or require a detour. Count disproved claims in one line and link the notes. If no claims surfaced, skip this section.

- **Confirmed** — Link the code and state the supported trigger and observed or demonstrated outcome.
- **Speculative** — Link the code, state what might happen under which condition, and name the missing evidence or smallest check. A synthetic failure with unknown real-world reachability belongs here. Omit disproved claims and scenarios the user has ruled out unless new evidence changes them.

Record evidence, dissent, dismissals and human overrides by claim ID. Keep verification scoped to reported claims.

## Walk through one decision at a time

After the reading list, return to the first code selection. Show a precise file and line link and the smallest useful before/after excerpt. Explain the trade-off in plain language, ask one question and wait. For example, a walkthrough might open like this.

> **1/4 · When does a draft expire?**
>
> `expiresAt = createdAt + 30 days` → `expiresAt = lastEdit + 30 days`
>
> Each edit now extends the draft’s lifetime. Should an active draft stay available indefinitely?

Pause for the human. Follow their latest interest immediately and keep a bookmark when they jump. No special commands required.

| What the human says | What to do |
| --- | --- |
| “Why?” or “What about older clients?” | Trace and explain the behavior, then stay on the item. |
| “Too strict” or “Use this instead” | Record a requested change and rationale. Leave the code alone. |
| “We don’t support that case” | Record the domain constraint. Surface contrary evidence if any, otherwise dismiss with the reason. |
| “Next” or “skip” | Advance without approving an undecided item. |
| “Go back” or “I changed my mind” | Reopen the item and preserve the superseded decision. |
| “Findings”, “pause” or “finish” | Summarize decisions and requested changes first. Keep confirmed and speculative bug notes separate. Save the bookmark and link the notes. |

## Keep the notes useful

Maintain one local Markdown file per session under `~/.local/state/review-with-me/<repo-key>/<session>.md`. Use a stable repository identifier that distinguishes same-named checkouts. Record the comparison and fingerprint, chosen reviewers, ranked reading list, separate bug notes, checks and gaps, evidence links, dissent, user decisions and reasons, and the next item. Use stable IDs. Update after each settled point or interruption. Omit credentials and raw private payloads. If local storage is unavailable, keep a copyable checkpoint in chat and say it was not saved.

Only explicit human decisions count as approval. Finishing with unresolved items is valid. After separately authorized fixes, verify affected findings and regressions. A new full council requires an explicit request.
