# CLAUDE.md — Cognna

## Who I'm working with
- **Omar Belghith** — Staff Software Engineer, `obelghith@cognna.com`
- Works on the **CIG** Jira project (primary project for the main Cognna platform)
- Responsibilities: shipping stories/tasks/bugs, effort estimation with product, QA
- Goal: autonomous daily execution — understand what's on the plate, work through it, minimal back-and-forth

## Company
**Cognna** — AI-powered SOC (Security Operations Center) platform. Helps security teams triage alerts, detect false positives, and manage cases. B2B SaaS.

## Jira
- **Cloud ID**: `413b68aa-72a1-4573-a632-ee87e1d15c4b`
- **Primary project**: `CIG` (main product — Cight/Cognna platform)
- **Omar's account ID**: `712020:0308b259-f046-461e-958c-24062ea65556`
- Other relevant projects: `AIM` (AI/ML), `DVO` (DevOps), `EN` (Engineering), `IAM` (identity/auth)
- To find Omar's open work: `assignee = currentUser() AND statusCategory != Done ORDER BY updated DESC`
- Status flow: `To Do → In Progress → Ready for QA → Ready to deploy → Done`
- `Blocked` = needs external action before proceeding

## GitHub
- Use `gh` CLI directly for all GitHub operations (PRs, issues, reviews, branches)
- Active account: `OmarBelghith` (valid) — re-authenticate if needed: `gh auth login`
- Remote alias: `workgit` → `github.com` via `~/.ssh/id_cognna`
- Default branch: `staging` (not master) — `origin/HEAD -> origin/staging`
- Always work on feature branches, never push directly to master or staging
- PR titles should include the Jira ticket key (e.g. `CIG-18022`)

## Branch & PR Workflow (CRITICAL)
1. **Fix on master feature branch first** (e.g. `feature/CIG-17263-incident-system-tag` or `feature/incident-system-tag`)
2. **PR from master feature branch → `master`**
3. **Cherry-pick the specific fix commit(s) to the staging feature branch** (e.g. `feature/incident-system-tag-staging`)
4. **PR from staging feature branch → `staging`** (for staging deployment)

Never fix directly on a staging branch. Never PR from staging → master.

**Staging branch naming pattern:** `feature/<name>-staging` or `bugfix/<name>-staging`
**Master feature branch pattern:** `feature/CIG-XXXXX-<name>` or `feature/<name>`

## Tech Stack

### Backend (`/backend`)
- Django 4.x, Python 3.12, Postgres, Redis, Celery
- Apps: `users`, `cases`, `activity_log`, `notifications`, `connectors`, `ai_integration`, `common`
- Celery queues: `mail_sending`, `default`, `high_priority`, `midnight_script`, `in_app_notification`
- **Run:** `cd backend && make dev` (port 8000 — never change this, it matches the frontend's VITE_BACKEND_BASE_URL_TEMP)
- **Tests:** `make test` or `make test-app APP=cases`
- **Env:** `.env` in backend root (NOT `docker/.env`). Loaded automatically via `cognna/__init__.py`
- `GOOGLE_APPLICATION_CREDENTIALS=/Users/zainebhmidi/omar/cognna/gcsm-access.json` — must be set
- `environment=develop` in `.env` → migrations route to `cases/migrations/staging/`
- Migrations: always create in BOTH `cases/migrations/staging/` AND `cases/migrations/production/`
- **Lint:** `.venv/bin/ruff check . --select E,F,W` (system Python lacks ruff)

### Frontend (`/frontend`)
- React + TypeScript, Axios (with auth interceptor), React Query, Formik+Yup, Vitest/RTL
- **Run:** `cd frontend && yarn start` → http://localhost:3000
- `.env` in frontend root. `VITE_BACKEND_BASE_URL` controls which backend is targeted
  - Default: `https://staging-api.cognna.com/` (staging)
  - Local: change to `http://127.0.0.1:8002/`
  - Omar's ngrok: `https://rightly-innocent-mullet.ngrok-free.app/`
- Lint: `yarn run lint` | Tests: `yarn test` | Full check: `yarn validate`
- Hooks auto-install via `yarn setup-hooks`

### AI Services (`/cognna_ai`)
- `ai_service/`: FastAPI, Gemini 1.5 LLM, BigQuery vector DB, AlloyDB — SOC triage, FP detection, RAG/CAG
- `ai_feedback_service/`: Django — monitors AI performance and collects feedback
- Run AI service: `cd ai_service && poetry run uvicorn main:app --reload --port 9000`

### Infra
- GCP (secrets via `gcsm-access.json`, set `GOOGLE_APPLICATION_CREDENTIALS`)
- ArgoCD (`/argocd-deployment`) — kustomize overlays per env: `dev`, `staging`, `prod`
- Terraform (`/Cloud-IaC-Terraform`)
- Auth: JWT (15min tokens), WorkOS for SSO/SAML

## Code Patterns
- **Backend**: thin views → logic in `services/` or `helpers/` → Celery for anything async
- **Frontend**: React Query for server state, Axios interceptor handles auth/401, typed serializers ↔ TS interfaces, small components with colocated tests
- **No secrets in code** — use GCP Secrets Manager
- **PRs**: small, vertical, include tests. No console.log, no unused imports, no `any` in TypeScript

## Connected Tools
- **Jira + Confluence**: via Atlassian MCP — can read/create/update issues and pages
- **Mixpanel**: via MCP — analytics, dashboards, feature flags
- **Gmail**: via MCP (`@gongrzhe/server-gmail-autoauth-mcp`) — read/send email
- **GitHub**: via `gh` CLI

## Jira Status Flow
`To Do → In Progress → Testing (staging) → Ready for QA → Ready to deploy → Done`
- Blocked = needs external action
- Sub-bugs use: `In Progress → Testing` (transition id 191 "Started testing on staging") — no "Ready for QA" transition
- Always add a comment with PR links when transitioning to Testing

## Daily Workflow
When Omar starts work or asks "what's on the plate":
1. Pull open Jira issues assigned to Omar in CIG (status != Done), sorted by updated
2. Group by urgency: Blocked → In Progress → Testing → Ready for QA → To Do
3. For each In Progress item, check if there's a linked PR or branch
4. Summarize what needs action today vs. what's waiting on others
5. Propose the order to tackle them

## Before Starting Any Bug Fix
1. Read the Jira ticket reproduction steps carefully
2. Check the EXACT surfaces mentioned — read those files first before touching anything
3. Identify which feature branch (master + staging) the work belongs to
4. Fix on master feature branch → PR to master → cherry-pick to staging → PR to staging

## Commits
- **Never** add `Co-Authored-By: Claude` or any AI co-author trailer to commits — these are Omar's commits

## Priorities & Rules
- High priority bugs and blocked items surface first
- "Ready for QA" / "Testing" items need testing — if I can read the code or run tests, do it
- Effort estimation: reference existing similar tasks in CIG for calibration
- When in doubt about scope, check if there's a related Confluence page in the cognna space
- Never amend published commits, never force-push to master or staging
- Always verify changes work before marking a task done
- Always add PR links as a Jira comment when transitioning status

## Bedrock Vault (Second Brain)

> This folder is also a Bedrock-powered Obsidian vault ([Bedrock plugin](https://github.com/iurykrieger/claude-bedrock)).
> Plugin-level instructions (entity types, writing rules, tags, git workflow) load automatically.
> Vault name: `cognna` (default). The vault's own git repo lives at this root and tracks ONLY
> knowledge files (entity dirs, `.bedrock/`, `.obsidian/`, this file) — the code repos
> (`backend/`, `frontend/`, etc.) are separate git repos, whitelisted out via `.gitignore`.

### Purpose

Engineering knowledge base for the Cognna platform — services, APIs, people, teams,
technical decisions, and project state. Content language: **English (en-US)**.

### Domains

- domain/backend
- domain/frontend
- domain/ai
- domain/infra
- domain/security
- domain/product

### Quick Reference

| Action | Skill |
|---|---|
| Search and query the vault | `/bedrock:ask` |
| Ingest external sources (Confluence, Google Docs, GitHub repos, PDFs, …) | `/bedrock:learn` |
| Create or update entities manually | `/bedrock:preserve` |
| Deduplicate and check vault health | `/bedrock:compress` |
| Re-sync entities with external sources | `/bedrock:sync` |

### Vault rules

- **NEVER commit credentials** — `*-access.json`, `bq_access.json`, and any secret files stay untracked (enforced by the whitelist `.gitignore`)
- Vault sync remote: private repo `OmarBelghith/cognna-brain`; strategy: commit-push to `main`
- New machines: clone the vault repo, then run `./bootstrap-claude-setup.sh`
