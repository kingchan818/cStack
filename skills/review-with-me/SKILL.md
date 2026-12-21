---
name: review-with-me
description: "Guide a human through critical code changes with a user-selected reviewer council and resumable notes. Use for 'review with me', 'let’s review together', 'pair review', 'walk me through this diff', 'guide me through this PR', or 'resume our review'. Leave standalone council requests and ordinary code reviews to their own workflows."
---

# Review with me

Ask the reviewers one question. **If the human has 15 minutes, which behavior changes most need their judgment?** The human makes the final decision.

Keep the project read-only. Only the facilitator writes local review notes. Never edit code, change Git state, post comments, update a PR, or run the standalone council’s automatic fix and scoring loop during a guided review. Questions, suggested replacements and approvals are review feedback. Begin implementation separately only when the user explicitly asks for fixes.

## Start or resume

For **resume**, open the matching notes first. Restore the current item and any interrupted discussion. Check whether the comparison changed. Flag affected decisions as stale and offer a focused look at the delta. Never silently carry approval across changed behavior or restart the council on resume.

For a **new review**, establish the exact comparison. Show the repository, branch or PR, base and head revisions, and whether staged, unstaged or untracked files are included. If the scope is ambiguous, ask which comparison the user wants. Pin the same comparison for all reviewers. For local edits, fingerprint the included changes and check again before combining reports. Keep results from different snapshots separate.

## Let the user pick the council

- Discover available providers, models and supported effort levels. In T3 use `orchestrator_capabilities` once per thread, refreshing on an error or provider change.
- Like `run-tickets`, offer one multi-select for **1–4 reviewers**. Label each option with provider, model and effort. List available previous choices first without preselecting them. If there is no multi-select, offer a numbered list and accept numbers or names in chat.
- Honor explicit choices in the request. For “review with me using Astra xhigh and Opus high”, skip the picker if both resolve unambiguously. Ask only for missing choices. Never substitute a model or change effort silently. If delegation is unavailable, say so and offer a solo walkthrough.
- Wait for selection before dispatch. Use fresh read-only reviewers in parallel, with the selected settings. Follow the host’s delegation rules. When using T3 `delegate_task`, set role `review`. Give each the same scope, constraints and relevant requirements. Keep private data out of briefs.

## Reach a shortlist

1. **Independent review.** Each reviewer examines the full comparison. Cover public contracts and compatibility, business rules and data integrity, and user-visible behavior and recovery. Include intentional breaking changes even when tests pass. Ask for ranked decisions, the before/after behavior, affected callers, source locations, evidence, assumptions and gaps. No fixes or nested delegation.
2. **Verify.** Merge duplicates by behavior. Check claims against real callers, schemas and supported inputs. Reproduce consequential failures with isolated, non-persisting checks where feasible. Record what actually ran. A synthetic failure establishes the tested behavior. Establish reachability separately before calling it a confirmed bug. Distinguish intended trade-offs, conditional risks, false positives and overly strict expectations.
3. **Deliberate once.** Share the merged candidates and counterevidence with the chosen reviewers for one bounded challenge of impact, assumptions and ranking. In T3 use fresh review delegates for this focused exchange. No second full scan. With one reviewer, challenge their reasoning yourself. Record agreement and serious evidence-backed dissent. Never present silence or a missing reviewer as consensus.
4. **Prioritize.** Lead with irreversible harm, broken contracts and decisions that need domain knowledge. Keep mechanical churn, tests and refactors in the notes unless they change risk. Show at most five items per batch, count any remaining critical items up front, and retain the rest in the notes. Never invent items to fill a batch.

## Walk through one decision at a time

Show the short ranked list once, then open the highest priority item. Use plain language, a precise file and line link, and the smallest useful excerpt. Ask one question, as in this example.

> **1/4 · Export format**
>
> The CSV export now writes dates as day/month/year. Existing importers expect year-month-day.
>
> **Evidence** — The old importer rejected the new sample locally. We don’t know how many customers still use it.
>
> **Recommendation** — Keep the original format for existing exports. Do we need to support those importers?

Pause for the human. Follow their latest interest immediately and keep a bookmark when they jump. No special commands required.

| What the human says | What to do |
| --- | --- |
| “Why?” or “What about older clients?” | Trace and explain the behavior, then stay on the item. |
| “Too strict” or “Use this instead” | Record a requested change and rationale. Leave the code alone. |
| “We don’t support that case” | Record the domain constraint. Surface contrary evidence if any, otherwise dismiss with the reason. |
| “Next” or “skip” | Advance without approving an undecided item. |
| “Go back” or “I changed my mind” | Reopen the item and preserve the superseded decision. |
| “Findings”, “pause” or “finish” | Summarize decisions, requested changes and open risks. Save the bookmark and link the notes. |

## Keep the notes useful

Maintain one local Markdown file per session under `~/.local/state/review-with-me/<repo-key>/<session>.md`. Use a stable repository identifier that distinguishes same-named checkouts. Record the comparison and fingerprint, chosen reviewers, checks and gaps, ranked checklist with stable IDs, evidence links, dissent, user decisions and reasons, and the next item. Update after each settled point or interruption. Omit credentials and raw private payloads. If local storage is unavailable, keep a copyable checkpoint in chat and say it was not saved.

Only explicit human decisions count as approval. Finishing with unresolved items is valid. After separately authorized fixes, verify affected findings and regressions. A new full council requires an explicit request.
