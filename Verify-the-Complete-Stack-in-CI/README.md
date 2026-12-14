# Verify the Complete Stack in CI

> Revised draft. See the [assignment question](assignment.md). Follow the published assessment until the revision goes live.

Copy `starter/workflow-template/stack-check.yml` to `.github/workflows/campus-events-stack.yml` at the repository root. The skeleton is not an active workflow. Use a scoped push to `stack-practice` (or a fresh practice branch) with filters for the starter directory and workflow file. Send the smoke request to `http://127.0.0.1:8095/api/events` after Compose is ready. Save and upload logs only on failure; clean up on both paths.

Push the prepared database-port fault, then restore only `compose.yaml` and push to the same branch. No pull request or merge. In **Workflow** and **Runs**, include the full YAML, repository and both run links, the HTTP 500 and `db:5433` log, artifact and cleanup results, the restored port diff, and the passing events request with skipped diagnostics and successful cleanup. Follow the published assessment for active submissions.
