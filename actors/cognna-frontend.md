---
type: actor
name: "cognna-frontend"
aliases: ["Frontend", "Cognna Frontend", "React App"]
category: "frontend"
description: "React/TypeScript web app for the Cognna SOC platform — case management, dashboards, alert triage UI"
repository: "https://github.com/cognna/frontend"
stack: "React · TypeScript · React Query · Axios · Formik · Vitest"
status: "active"
team: "[[cognna-engineering]]"
criticality: "very-high"
pci: false
known_issues: []
sources: []
last_synced_at: ""
last_synced_sha: ""
updated_at: 2026-07-07
updated_by: "init@agent"
tags: [type/actor, status/active, domain/frontend]
---

# cognna-frontend

> React/TypeScript web app for the Cognna SOC platform — case management, dashboards, alert triage UI.

## Details

| Field | Value |
|---|---|
| Repository | https://github.com/cognna/frontend |
| Stack | React · TypeScript · React Query · Axios · Formik · Vitest |
| Status | active |
| Criticality | very-high |
| PCI | no |
| Team | [[cognna-engineering]] |

## Dependencies

- [[cognna-backend]] — REST API (staging default: `https://staging-api.cognna.com/`)

## Related Topics

- [[2026-07-feature-automated-case-lifecycle]] — Mark as Benign checkbox and simplified resolution modal
