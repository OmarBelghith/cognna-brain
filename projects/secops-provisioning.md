---
type: project
name: "SecOps Provisioning"
aliases: ["SecOps Provisioning", "SecOps Steps"]
description: "Provision SecOps ingestion infrastructure — service-account IAM grants, BigQuery observability write, and related pipeline steps"
status: "in-progress"
deadline: ""
progress: "Steps 12 & 13 in Testing (CIG-19038) — PR cognna/backend#4695 green, awaiting review"
blockers: []
action_items:
  - description: "Get backend PR #4695 reviewed and merged"
    status: "todo"
    deadline: ""
    owner: "[[omar-belghith]]"
focal_points: ["[[omar-belghith]]"]
related_topics: ["[[2026-07-feature-automated-case-lifecycle]]"]
related_actors: ["[[cognna-backend]]"]
related_teams: ["[[cognna-engineering]]"]
sources: ["https://cognna.atlassian.net/browse/CIG-19038"]
updated_at: 2026-07-07
updated_by: "init@agent"
tags: [type/project, status/in-progress, domain/infra]
---

# SecOps Provisioning

> Provision SecOps ingestion infrastructure — service-account IAM grants, BigQuery observability write, and related pipeline steps.

## Overview

Multi-step provisioning workstream for SecOps ingestion. Steps 12 & 13 (ingestion SA IAM grants + BQ observability write) are implemented and in Testing under CIG-19038.

## Status

| Field | Value |
|---|---|
| Status | in-progress |
| Deadline | — |
| Progress | Steps 12 & 13 in Testing — PR cognna/backend#4695 green, awaiting review |

## Action Items

| Item | Status | Deadline | Owner |
|---|---|---|---|
| Get backend PR #4695 reviewed and merged | todo | — | [[omar-belghith]] |

## Focal Points

| Person | Role |
|---|---|
| [[omar-belghith]] | lead |

## Related Topics

| Topic | Relation |
|---|---|
| [[2026-07-feature-automated-case-lifecycle]] | parallel workstream |

## Related Actors

| Actor | Relation |
|---|---|
| [[cognna-backend]] | target system |

## Related Teams

| Team | Relation |
|---|---|
| [[cognna-engineering]] | owning team |
