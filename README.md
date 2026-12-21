# cStack

cStack keeps `run-tickets`, `review-with-me` and `verify-findings` in [skills/](skills/). The [skills.sh CLI](https://github.com/vercel-labs/skills/blob/main/docs/commands.md#skills-install) restores third-party skills from the commits and hashes in [skills-lock.json](skills-lock.json).

## Contents

1. [Skills](#skills)
2. [Install](#install)
3. [Add a skill](#add-a-skill)
4. [Credits](#credits)

## Skills

| Skill | What it does | Source |
| --- | --- | --- |
| `grill-with-docs` | Grills you on a plan against the project's docs and glossary. | Matt Pocock |
| `wayfinder` | Maps an unclear problem into questions to answer first. | Matt Pocock |
| `reframe` | Finds the technical terms for your idea, checks real examples, and rewrites your description. | Poteto |
| `to-spec` | Turns the conversation into a spec. | Matt Pocock |
| `to-tickets` | Breaks a spec into tracer-bullet tickets with blocking edges. | Matt Pocock |
| `run-tickets` | Asks which task agent, QA agent and reviewer council (1–4) to use, then builds the tickets autonomously on a branch ahead of master. | Own |
| `review-with-me` | Say “review with me” to pick 1–4 reviewers. They choose the code worth reading and automatically run `verify-findings` on suspected bugs. You review one decision at a time and can resume later. | Own |
| `verify-findings` | Checks existing review claims against real callers and contracts, challenges disputed evidence and separates confirmed defects from open questions. | Own |
| `handoff` | Writes a handoff so another session can continue. | Matt Pocock |
| `unslop` | Cuts AI tells from writing. | Poteto |
| `bro` | Restates the last message in plain language. | Poteto |
| `in-your-own-words` | Restates what you think the user's goal and problem are, to check understanding. | Poteto |
| `full-stop` | Finish the task end-to-end to a merge-ready PR, then stop. Never merges. Trigger: "full stop". | Theo Browne |
| `council` | Three flagship models from three providers score the work in parallel (N/10) until all pass. Trigger: "council". | Theo Browne |

## Install

With Git, Node.js and npm installed, run the following to use the whole stack across projects.

```sh
git clone https://github.com/kingchan818/cStack.git
cd cStack && ./install.sh
```

`install.sh` runs a frozen restore into `.agents/skills/` before linking both local and restored skills into `~/.agents/skills/` and `~/.claude/skills/`. It backs up conflicting entries separately under `~/.agents/.cstack-backup/`. Run it again after pulling updates, including when upgrading from a checkout that stored third-party copies in `skills/`.

For a project-only restore, run `npx skills install` from the cStack root. This restores the locked dependencies without changing global links. Git ignores the generated copies and project agent links.

## Add a skill

**Third-party skills** — Use `skills add` from the cStack root. This example refreshes `council` from upstream.

```sh
npx skills add t3dotgg/tstack --skill council --project --agent universal -y
./install.sh
```

Use `owner/repo@<full-commit-sha>` to select a specific revision. Review the lockfile diff and update the table and credits as needed. Commit `skills-lock.json` and the documentation. Leave downloaded files in the ignored directory.

**Your own skills** — Add `skills/<name>/SKILL.md`, update the table and run `./install.sh`.

## Credits

Upstream sources are [Matt Pocock’s skills](https://github.com/mattpocock/skills), [Poteto’s pstack](https://github.com/cursor/plugins/tree/main/pstack) and [Theo Browne’s tstack](https://github.com/t3dotgg/tstack). See [third-party notices](THIRD_PARTY_NOTICES.md) for the licences.
