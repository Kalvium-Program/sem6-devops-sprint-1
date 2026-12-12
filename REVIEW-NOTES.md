# Sprint 1 DevOps draft: review and blockers

**Internal planning document. Not student-ready.** This local draft does not change published lessons, assessments, rubrics or slugs. Original materials remain untouched. The 20–30-minute target has not been measured. A repository owner and visibility have not been specified; no remote has been created.

## Mapping and proposed assessment changes

The Scheduler lists all 15 LUs below as published assignments. Each local assignment has three numbered tasks. Folder names use the LLD title. Proposed evidence is subject to evaluator and assessment approval; current published PDF requirements remain in force.

| LU | Assignment folder | Source starter | Proposed scope and evidence | Status |
|---|---|---|---|---|
| 2.3 | Use-the-Terminal-to-Inspect-an-Application | sw-sem6-terminal-inspection-starter | 3 → 2: inspect/call, then diagnose/fix/rerun; consolidate six screenshots | Draft; terminal run partially checked |
| 2.4 | Track-and-Review-DevOps-Changes | sw-sem6-devops-review-starter | Existing issue, change and review/merge must be reconciled with no-PR direction | Awaiting approval |
| 2.6 | Build-Your-Application-Image | sw-sem6-image-build-student-starter | 3 → 2: complete/build, then run/verify; consolidate six screenshots | Draft; Docker untested |
| 2.7 | Improve-and-Lint-Your-Dockerfile | sw-sem6-image-improvement-starter | 3 → 2: context/cache, then user/lint/health; consolidate seven screenshots | Draft; workload reduction and Docker untested |
| 2.8 | Keep-Data-When-Containers-Change | sw-sem6-storage-student-starter | 3 → 2: record, then replace/check; one record rather than two | Draft; Docker untested |
| 2.10 | Run-Your-Stack-with-Docker-Compose | sw-sem6-compose-student-starter | 3 → 2: configure/validate, then run/check/safe stop | Draft; Docker untested |
| 2.11 | Connect-Services-on-the-Compose-Network | sw-sem6-compose-network-starter | 3 → 2: diagnose/fix, then verify/explain; quiz conversion remains pending | Draft; Docker untested |
| 2.12 | Protect-and-Restore-PostgreSQL-Data | sw-sem6-postgres-recovery-student-starter | Do not choose between conflicting assessed scenarios | Awaiting approval |
| 2.14 | Route-Application-Requests-with-Nginx | sw-sem6-nginx-student-starter | 3 → 2: configure/run, then diagnose/recover | Draft; Docker untested |
| 2.15 | Find-and-Fix-Failures-Using-Logs | sw-sem6-service-logs-starter | 3 → 2: diagnose logs, then fix/verify; remove separate handoff file | Draft; Docker untested |
| 2.16 | Write-a-Repeatable-Health-Check-Script | sw-sem6-health-check-script-starter | Source conflict and possible quiz conversion | Awaiting approval |
| 2.17 | Create-Your-First-CI-Workflow | sw-sem6-ci-student-starter | Create-vs-extend and no-PR evidence decisions | Awaiting approval |
| 2.18 | Build-Lint-and-Test-in-CI | sw-sem6-ci-pipeline-starter | Proposed 3 → 2; root workflow design, trigger tests and evidence approval required | Awaiting approval |
| 2.19 | Verify-the-Complete-Stack-in-CI | sw-sem6-stack-ci-student-starter | Proposed 3 → 2; root workflow design, no-PR test and scored rubric alignment required | Awaiting approval |
| 2.21 | Roll-Back-Safely-and-Write-the-Runbook | sw-sem6-rollback-student-starter | Preserve baseline, failure, safe recovery, verification and independent check; retain three essential outcomes | Awaiting approval and validation |

## Conflicts and recommended decisions

- **2.12:** LLD outcome includes replacing a database container and proving data retention, plus restoring a logical backup into a separate disposable database. Local assignment backs up, simulates deletion, restores to a separate database and copies a recovered record. Recommend deciding whether both retention and separate-target restoration must be individually assessed; do not restore over the original or drop either proof silently.
- **2.16:** LLD title and outcome and local assignment specify a shell health-check script; LLD assessment details instead specify a CI workflow. Recommend verifying the published assessment, retaining the script as the primary practical exercise pending any approved quiz decision. A quiz cannot prove script execution.
- **2.17:** LLD outcome and local assignment ask students to create the first workflow; LLD assessment details ask them to extend one with build and lint. Recommend using the first-workflow outcome only after the published assessment is confirmed and preserving build/lint extension for the following exercise.
- **2.4:** LLD expects a reviewed configuration change with a linked issue and peer/authorised merge; local assessment asks for a PR, self-check and merge. Current direction is no new PR/merge requirement. Recommend requesting an explicit decision on whether a non-PR review record can replace the assessed review/merge outcome. Do not assert that it is equivalent.
- **2.17–2.19:** Existing instructions use PR-triggered failing and passing runs. Recommend piloting isolated root-level workflows with explicit `workflow_dispatch` inputs or carefully scoped push paths in a test fork, separate prepared-failure commits and log evidence; check event permissions, exact paths, concurrency and fork Actions enablement. A `workflow_dispatch` trigger must exist on the default branch and requires a deliberate safe workflow lifecycle. It is not automatically equivalent to a PR trigger. No such design is implemented or verified here.
- **2.19/2.21:** These assessments have documented marks, rubrics and specific evidence. Scope or evidence changes require rubric and platform alignment; do not replace published requirements from this draft.
- **2.11/2.16:** Quiz conversions remain unapproved. Both practical folders remain present.
- **Published progress:** Confirm attempts, scores, evaluator requirements, links and student progress before changing assessment types or submissions. No platform changes have been made.

## Proposed repository design, not implemented

Keep one independent `starter/` in each title-named assignment folder. A student forks and clones once and starts each assignment from that folder, without depending on files changed in an earlier assignment. Assignment READMEs use the same headings: learning goal, scenario, prerequisites, starter, tasks, expected output, checklist, PDF evidence, cleanup and troubleshooting. Eight READMEs are review drafts; the remaining seven deliberately do not pretend to contain approved instructions.

For GitHub Actions, investigate one root workflow per CI exercise, with assignment-specific working directories and path-scoped triggers or `workflow_dispatch`; isolate failures and logs by exercise. A workflow must be available on the default branch for manual dispatch, path filters need deliberate handling for workflow-file changes, and Actions must be enabled in a fork. A student writing workflows themselves needs a separate way to install and enable just the relevant incomplete workflow at the root; automation must not accidentally activate another exercise or provide the solution. Test push/dispatch, failure, recovery and unrelated-file changes in a disposable fork before deciding. No working implementation or trigger isolation is claimed.

Compose isolation must address not only `-p` project names but explicit external volume names, fixed host ports and helper scripts. Audit every starter and allow only cleanup of resources created for that exercise. Changing an external volume name can affect existing data, so migrate only in an isolated test copy.

## Technical and provenance limits

Sources inspected: the supplied `Simulated Work _ Even Sem 2026-27 _ Internal Master Workbook.xlsx`, Semester 6 Scheduler and LLD; local `sprint-1|sem - 6/m2-Lxx/run-01/final/assignment.md` for each listed LU; and the previous restructuring analysis. Upstream starters were cloned as technical snapshots from the named Kalvium-Program repositories. Their upstream READMEs and `.github` folders were not copied; GitHub Actions source examples for 2.18/2.19 were placed in `starter/workflow-template/` and are not active. Other starter files may still contain upstream-specific names, fixed resource names, paths or PR instructions. The blocked folders are not usable student assignments. Review these details and the upstream reuse permissions before publication.

Checks: 15 folders each have a README and nonempty starter; `bash -n` passed for the supplied shell scripts; a basic scan found no common token or private-key patterns. In a temporary copy of the terminal starter, `npm ci` and its one Node test passed, and the preview returned HTTP 200 while the probe changed from exit 7 to 0 after correcting its port. This used Node 25, not the specified Node 22, and did not test every README step.

Docker daemon was unavailable. No Docker runtime, GitHub-hosted workflow or fresh-fork exercise was validated. Root setup has not been validated on Node 22, Windows/WSL or a clean student machine. No classroom timing was measured. Compose projects, external volume names, fixed host ports, and scripts require a complete isolation audit; do not run this draft against shared data. Some starters use intentionally insecure disposable local database settings; never deploy them.
