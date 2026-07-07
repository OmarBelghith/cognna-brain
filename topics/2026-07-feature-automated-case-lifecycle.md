---
type: topic
title: "Automated Case Lifecycle & Workflow Optimization"
aliases: ["CIG-18022", "Automated Case Lifecycle", "Mark as Benign"]
category: "feature"
status: "open"
people: ["[[omar-belghith]]"]
actors: ["[[cognna-backend]]", "[[cognna-frontend]]"]
objective: "Auto-manage case statuses and reminders based on activity — final-notice emails, auto-closure after inactivity, Benign tagging with parent-child cascade, and On Hold status flip on client comments"
created_at: 2026-07-07
sources: ["https://cognna.atlassian.net/browse/CIG-18022"]
updated_at: 2026-07-07
updated_by: "init@agent"
tags: [type/topic, status/open, category/feature, domain/backend]
---

# Automated Case Lifecycle & Workflow Optimization

> Auto-manage case statuses and reminders based on activity — final-notice emails, auto-closure after inactivity, Benign tagging with parent-child cascade, and On Hold status flip on client comments.

## Context

CIG-18022. Feature is code-complete and in UAT (Toka Mostafa testing). Master PRs: backend #4680, frontend #2656. Covers daily reminders, day-14 final warning, day-15 auto-close with system comment, "Mark as Benign" checkbox with optional resolution description, Benign system tag with case→alert cascade, and status flip when a client comments on an On Hold case.

## People Involved

| Person | Role |
|---|---|
| [[omar-belghith]] | feature owner |

## Actors Involved

| Actor | Relation |
|---|---|
| [[cognna-backend]] | lifecycle logic, celery jobs, Benign tag cascade |
| [[cognna-frontend]] | close-case modal, Mark as Benign checkbox |

## History

| Date | Event |
|---|---|
| 2026-06-04 | PRs up for code review (BE #4600/#4599, FE #2656/#2655) |
| 2026-06-15 | UAT review posted by QA with extra cases to handle |
| 2026-07-06 | UAT review comment updated — re-close resolution overwrite, tag propagation edge cases, PDF export |
| 2026-07-07 | Topic created during vault initialization |

## Decisions

- Benign tag can be added from the tag list on both cases and alerts, including at case creation (Dai Aldrees, Jun 14)
- Auto-closure does not add the Benign tag — only the system-closed comment
- Only client-user comments flip On Hold → Open (not MSSP users)

## Next Steps

- [ ] Close the gap between QA's updated UAT findings and PR #4680
- [ ] Resolve the Mamlka MSSP status-flip question (waiting on Dai)

## Related Projects

- [[secops-provisioning]] — parallel workstream owned by the same engineer
