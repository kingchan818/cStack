# Choosing models

The user picks every model, every run. Ask before anything starts; record the answers in the ledger.

## Startup questions

Call `orchestrator_capabilities` once, then ask in one `AskUserQuestion` call. Build the options from the providers and models it lists as available; put models from **Previously used** first. Every option label names provider, model and effort.

1. **Task agent**: builds every ticket and makes every fix. One model.
2. **QA agent**: checks the finished work end to end, in a fresh context. One model and effort.
3. **Reviewer council**: `multiSelect`, 1 to 4 members, each reviewing every ticket.
4. **On failure**: what to do when a model fails on a rate limit or capacity. Options: retry once, then ask me; swap to a model I name, once (the user names it per role, via Other); stop and ask me right away. A failure for any other reason is always reported, never substituted.

## Settings for every delegate

- Fast mode off, `serviceTier: default` wherever the provider offers it (Codex defaults to `priority`).
- Task agent: role `implementation`, isolation `shared`, one thread for the whole run.
- Council members: role `review`, a fresh `delegate_task` for every review.
- QA agent: role `test`, isolation `shared`, fresh context, started once.

## Previously used

Offer these first; they are history, not defaults.

| Role | Provider | Model | Settings |
| --- | --- | --- | --- |
| Task agent | `codex` | `gpt-6.1-sol` | `reasoningEffort: high` |
| Council | `codex` | `gpt-6.2-astra` | `reasoningEffort: high` |
| Council | `antigravity` | `gemini-4-neon` | `thought_level: high` |
| Council | `cursor` | `grok-4.7` | `reasoning_effort: high` |
| Council | `codex` | `gpt-6.2-sol` | `reasoningEffort: high` |
| Council / swap | `claudeAgent` | `claude-opus-5-5` | `effort: medium` |
| QA agent | `codex` | `gpt-6.1-sol` | `reasoningEffort: medium` |
