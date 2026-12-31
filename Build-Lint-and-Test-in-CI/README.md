# Build, Lint and Test in CI

> Revised draft. See the [assignment question](assignment.md). Follow the published assessment until the revision goes live.

Start from clean `main` in your existing [Sprint 1 fork and clone](https://github.com/Kalvium-Program/sem6-devops-sprint-1). Capture `git status --short`, `git remote -v` and your practice branch. Copy `starter/workflow-template/ci.yml` to `.github/workflows/campus-events-pipeline.yml` at the repository root. Use push filters for the practice branch, the starter directory and the workflow file. The template stays inactive until copied.

Keep `ubuntu-24.04` and read-only contents permission. Set `defaults.run.working-directory` to `Build-Lint-and-Test-in-CI/starter/events-api`. Use checkout `11bd71901bbe5b1630ceea73d27597364c9af683`, setup-node `49933ea5288caeca8642d1e84afbd3f7d6820020` with Node 22, `npm ci`, `npm test`, `hadolint/hadolint:v2.12.0`, then `docker build -t campus-events:ci .`.

Push the prepared seat-rule fault and then restore only `events.js` on the same branch. No PR or merge. Submit **Workflow** and **Runs** in one PDF: both workflow paths, full YAML, hosted links, failed test and skipped steps, restore diff and push, and successful recovery build. Follow the published assessment for active submissions.
