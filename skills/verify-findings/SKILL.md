---
name: verify-findings
description: "Verify existing code review findings before reporting them. Use automatically within review-with-me, or when asked to check suspected false positives, reconcile reviewers, or verify a bug list. Does not start a new review or implement fixes."
---

# Verify findings

Keep the project and Git state read-only. In a guided review, inherit the pinned comparison, selected reviewers, effort, human constraints and notes. Only the facilitator writes the guided session notes outside the project. Standalone, return results in chat. Standalone, use the supplied findings and identify the revision and local changes they concern. Ask only if the claims or target are ambiguous. Never silently expand the council or switch models.

## Prepare the claims

Wait for independent nominations before sharing claims. Split each report into stable IDs with one trigger, observable outcome and alleged violated expectation each. Merge only matching triggers, outcomes and expectations. Keep original evidence and provenance private from initial verifiers. Separate related claims such as “a draft appears” and “a cancelled draft stays visible.”

## Verify independently

Assign claims round-robin to a different selected reviewer from the originator. Batch by verifier. Prefer someone who did not also raise the claim. If everyone raised it or there is one reviewer, the facilitator independently checks it. For solo work, perform a separate countercheck, skip council exchanges and judging, disclose the lack of independent review and leave unresolved disputes speculative. Follow host delegation rules, use read-only review roles, and forbid nested delegation.

Give the verifier the pinned scope, claim, relevant requirements and this neutral task:

> Trace the exact trigger from a supported caller through configuration, guards and error paths. What happens, and which contract applies? Look for evidence both for and against. Cite locations, observed results and remaining gaps. Identify the smallest check that could change your conclusion.

Check tests, documentation and relevant history for intent. A same-change test can establish intent while leaving a conflict with an existing contract unresolved. Check whether the comparison introduces the behavior or merely exposes an older issue.

Prefer a small reproduction when it can settle the question. Use an isolated temporary directory with minimal copied inputs and mocks. Avoid project writes, worktrees, external services, credentials and production data. Inspect commands for side effects first. Clean up your own scratch files. Record the check and result or why it was skipped. A mock reproducing an impossible input proves nothing about caller reachability.

If no relevant code path, contract or observed symptom supports a conjecture, record it as unsupported in the audit trail with the missing link. Count it separately from disproved claims. Keep it out of bug notes unless new evidence establishes plausibility. In standalone checks, account for each supplied claim in chat.

## Resolve disagreement

Escalate disputed, ambiguous or high-impact claims (data loss, unauthorized disclosure, irreversible writes or comparable harms) to all selected reviewers. Share the strongest evidence on both sides, including the original reporter's case. Invite corrections with a concrete new trace, applicable contract, counterexample or check result. A new citation must change what is known. Rewording, votes and withdrawals carry no weight.

Allow at most two rebuttal rounds per claim, batched into at most two council-wide exchanges per snapshot. Stop earlier when settled or no material evidence emerges. Do not reset the limit by renaming a claim. Never rerun the full scan.

Only for high-impact disputes still open, request one fresh blind review per batch using an available selected model, preferably a different family from the reporter. Omit identities, votes and prior verdicts. Supply the claim, pinned scope, strongest cases and citations. Require independent citation checks and direct counterevidence for dismissal. If unavailable or inconclusive, retain the dispute as speculative. No judge may invent a missing product requirement.

## Apply evidence rules

The facilitator verifies citations and snapshot stability before reporting. Separate changed snapshots and recheck affected claims. Apply these rules regardless of consensus:

- **Confirmed** requires a supported reachable trigger, demonstrated or fully traced outcome and a violated expectation with a source. State remaining dissent. If a material contradiction remains unresolved, use speculative.
- **Disproved** requires specific counterevidence defeating the claim in its stated scope, such as a guard that dominates every relevant caller. Passing unrelated tests, silence or lack of reproduction cannot disprove it.
- **Intentional** describes a supported design choice. Keep genuine open decisions in the reading list. Evaluate any distinct contract violation separately even if the behavior was intended.
- **Speculative** covers plausible unresolved claims. State the missing evidence, strongest objection and smallest settling check. Label exhausted budgets and unavailable verification explicitly.

Return compact evidence per ID, including trigger, outcome, contract, citations, verdict, dissent and next check. In guided sessions use the parent's presentation and notes. Standalone, group confirmed and speculative claims separately, surface open design decisions and count disproved claims. Never imply that a pending check is complete.

Keep dismissed evidence and human overrides in session notes. Across sessions reuse only explicit human domain constraints from the same repository. Record the supporting invariant, location and fingerprint. Revalidate scope and dependencies before applying it. Expire stale assumptions and surface contrary evidence. Never auto-suppress a claim because a previous reviewer dismissed it.
