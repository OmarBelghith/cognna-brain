---
type: actor
name: "cognna-backend"
aliases: ["Backend", "Cognna Backend", "Django Backend"]
category: "api"
description: "Core Django backend for the Cognna SOC platform — cases, users, notifications, connectors, AI integration"
repository: "https://github.com/cognna/backend"
stack: "Python 3.12 · Django 4.x · Postgres · Redis · Celery"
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
tags: [type/actor, status/active, domain/backend]
---

# cognna-backend

> Core Django backend for the Cognna SOC platform — cases, users, notifications, connectors, AI integration.

## Details

| Field | Value |
|---|---|
| Repository | https://github.com/cognna/backend |
| Stack | Python 3.12 · Django 4.x · Postgres · Redis · Celery |
| Status | active |
| Criticality | very-high |
| PCI | no |
| Team | [[cognna-engineering]] |

## Dependencies

- Postgres, Redis, Celery queues (`mail_sending`, `default`, `high_priority`, `midnight_script`, `in_app_notification`)
- GCP Secrets Manager for credentials

## Related Topics

- [[2026-07-feature-automated-case-lifecycle]] — BENIGN status, cascade, and auto-close logic

## Related Projects

- [[secops-provisioning]] — ingestion SA IAM grants and BQ observability write
