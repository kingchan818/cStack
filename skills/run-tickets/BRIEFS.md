# Brief templates

Fill the `<placeholders>`. Point to files; never paste code or build history. Hard rules live in the repo's `CLAUDE.md` and the spec, so each brief points there.

## Task agent (send once, at the start)

> You are the task agent for `<spec title>`. Work only in `<worktree>` on branch `<run-branch>`. Read `CLAUDE.md`, `<spec path>` and `<other context files>`; use their terms. I will send you one ticket at a time.
>
> For each ticket: build it test-first at the spec's seams, testing external behaviour, not internals. Before reporting, run `<full check command>` and tick every acceptance criterion in the ticket file. If a criterion cannot be met, stop and explain; keep every criterion as written. Leave the spec, decisions and other tickets as they are: if you think they are wrong, say so in your report. Commit once per ticket in the repo's commit format with the trailer `Co-Authored-By: <model name> <noreply@<provider domain>>`, set the ticket status to `review`, then reply exactly `TICKET <NN> READY FOR REVIEW <sha>` plus a five-line summary, and wait. Apply review fixes as new commits and reply `TICKET <NN> FIXES READY <sha>`. Continue only after `TICKET <NN> APPROVED`.
>
> Hard rules: `CLAUDE.md` and `<hard rules pointer>`. Local only: no push, no PR, no shared environments, no real third-party sites.

## Reviewer (fresh for each call)

> Read-only review: change no files, commit nothing, run no dev servers, contact no external site. Repo: `<worktree>`. Review commits `<base>..<head>` for ticket `<ticket path>` against its acceptance criteria, `<spec path>`, and the hard rules in `CLAUDE.md`. You may run `<full check command>`. Check: correctness, acceptance criteria actually met, tests drive external behaviour at the agreed seams, no scope creep, no secrets, glossary terms used. Reply under 400 words: score out of 10, findings ranked most severe first with file:line, each marked `BLOCKER` or `NOTE`, then `VERDICT: APPROVE` or `VERDICT: CHANGES`. A `BLOCKER` names the acceptance criterion, spec item or hard rule it breaks, describes realistic behaviour, and gives a failing test case; everything else is a `NOTE`. `CHANGES` requires at least one `BLOCKER`. Items on the Later list in `<ledger path>` are notes.

Fix-only rounds append:

> Review only `<previous head>..<head>`. Confirm these blockers you raised are closed: `<list>`. Keep findings to this diff.

## QA agent (fresh context, once)

> You are checking `<product>` as a newcomer. Read only `CLAUDE.md`, `README.md` and `<spec path>`. Write no product code. Run these checks against local services only: `<demo steps from the spec>`. Drive every step through the real entry points (UI, CLI, queue, worker). List any data you set up by hand in the report's first section. Start apps the way the README says. For every check, take a screenshot no wider than 1280px and save it as `<run folder>/qa/screenshots/NN-<step>.png`. Write `<run folder>/qa/qa-report.md`: a table of contents, one section per step (exact commands, expected, PASS or FAIL, embedded screenshot), a summary table, then failures with steps to reproduce. Stop a step at its first failure and report it. Reply `QA COMPLETE` with one line per step, then wait: I may ask you to rerun a step after a fix.
