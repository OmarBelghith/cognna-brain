# cognna-brain

Omar's second brain for the Cognna platform — a [Bedrock](https://github.com/iurykrieger/claude-bedrock)-powered Obsidian vault.

This repo tracks **only knowledge files**: entity notes (`actors/`, `people/`, `teams/`, `topics/`, `discussions/`, `projects/`, `fleeting/`), vault config (`.bedrock/`), and Obsidian config (`.obsidian/`). The Cognna code repositories live in the same folder locally but are separate git repos, excluded by the whitelist `.gitignore`.

## Setting up a new machine

```bash
# 1. Clone this vault where you keep Cognna work
git clone git@github.com:OmarBelghith/cognna-brain.git cognna
cd cognna

# 2. Install Claude Code plugins + register the vault
./bootstrap-claude-setup.sh

# 3. Clone the code repos into the same folder (they stay untracked here)
git clone git@github.com:cognna/backend.git
git clone git@github.com:cognna/frontend.git
# ... etc

# 4. Open this folder in Obsidian ("Open folder as vault")
```

## Day-to-day

| Action | Skill |
|---|---|
| Ask the vault anything | `/bedrock:ask` |
| Ingest a Confluence page, Google Doc, repo, or PDF | `/bedrock:learn` |
| Save knowledge manually | `/bedrock:preserve` |
| Dedup + health check | `/bedrock:compress` |
| Re-sync external sources | `/bedrock:sync` |

Entity edits are committed and pushed to `main` (trunk-based, `commit-push` strategy).
