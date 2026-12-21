# cStack

My own skill stack for coding agents (Claude Code, Codex, and any agent that reads `~/.agents/skills`).

## Contents

1. [Skills](#skills)
2. [Install](#install)
3. [Add a skill](#add-a-skill)
4. [Credits](#credits)

## Skills

The workflow runs top to bottom: shape the idea, write the spec, cut tickets, build them.

| Skill | What it does | Source |
| --- | --- | --- |
| `grill-with-docs` | Grills you on a plan against the project's docs and glossary. | Matt Pocock |
| `wayfinder` | Maps an unclear problem into questions to answer first. | Matt Pocock |
| `reframe` | Finds the technical terms for your idea, checks real examples, and rewrites your description. | Poteto |
| `to-spec` | Turns the conversation into a spec. | Matt Pocock |
| `to-tickets` | Breaks a spec into tracer-bullet tickets with blocking edges. | Matt Pocock |
| `run-tickets` | Asks which task agent, QA agent and reviewer council (1–4) to use, then builds the tickets autonomously on a branch ahead of master. | Own |
| `review-with-me` | Say “review with me” to pick 1–4 reviewers. They compare evidence and prioritize breaking changes. You decide one item at a time, with local notes for resuming later. | Own |
| `handoff` | Writes a handoff so another session can continue. | Matt Pocock |
| `unslop` | Cuts AI tells from writing. | Poteto |
| `bro` | Restates the last message in plain language. | Poteto |
| `in-your-own-words` | Restates what you think the user's goal and problem are, to check understanding. | Poteto |
| `full-stop` | Finish the task end-to-end to a merge-ready PR, then stop. Never merges. Trigger: "full stop". | Theo Browne |
| `council` | Three flagship models from three providers score the work in parallel (N/10) until all pass. Trigger: "council". | Theo Browne |

## Install

```sh
git clone https://github.com/kingchan818/cStack.git
cd cStack && ./install.sh
```

`install.sh` symlinks each folder in `skills/` into `~/.agents/skills` and `~/.claude/skills`. Anything already there under the same name moves to `~/.agents/.cstack-backup/<timestamp>/` first.

## Add a skill

1. Copy the skill folder (with its `SKILL.md`) into `skills/`.
2. Run `./install.sh`.
3. Add a row to the table above, then commit and push.

## Credits

The `full-stop` and `council` skills come from [t3dotgg/tstack](https://github.com/t3dotgg/tstack) under the MIT licence; see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). Skills marked Matt Pocock come from [mattpocock/skills](https://github.com/mattpocock/skills) under the MIT licence; see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). Skills marked Poteto are adapted from [poteto](https://github.com/poteto)'s skills.
