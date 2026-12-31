# Assignment: Build, Lint and Test in CI

Campus Events has passing tests, but CI does not yet check that the Dockerfile can build. Extend the workflow, then show why a failed test stops the image build. Use your existing [Sprint 1 fork and clone](https://github.com/Kalvium-Program/sem6-devops-sprint-1). No separate repository, local Docker build, pull request or merge is required.

## Task 1: Extend the workflow

From the repository root on `main`, run these commands before creating your practice branch:

```bash
git branch --show-current
git status --short
git remote -v
```

Capture `main`, both command outputs, and your fork's remote. A clean `git status --short` prints nothing; keep the command and the following prompt visible. Do not include credentials in a remote URL or capture. Confirm that Actions is enabled and your reviewer can open the run links.

Run `git switch -c pipeline-practice`. If that branch exists, create a fresh branch and use its name consistently in your workflow, commits and both runs. Capture the branch creation or evidence identifying your branch.

Copy `Build-Lint-and-Test-in-CI/starter/workflow-template/ci.yml` to `.github/workflows/campus-events-pipeline.yml` at the repository root. In **Workflow**, name both paths and include the complete final YAML.

- Run on `push` to your practice branch. Include both path filters: `Build-Lint-and-Test-in-CI/starter/**` and `.github/workflows/campus-events-pipeline.yml`. Remove `pull_request`.
- Use `ubuntu-24.04` and `permissions: contents: read` as nested YAML. Set `defaults.run.working-directory` under the job to `Build-Lint-and-Test-in-CI/starter/events-api`. Remove the step-specific directory.
- Use these six steps in this exact order. Replace the checkout pin in the template if it differs.

| Order | Step | Required action or command |
|---|---|---|
| 1 | Check out code | `actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683` |
| 2 | Set up Node.js | `actions/setup-node@49933ea5288caeca8642d1e84afbd3f7d6820020` with `node-version: 22` |
| 3 | Install dependencies | `npm ci` |
| 4 | Run tests | `npm test` |
| 5 | Lint Dockerfile | `docker run --rm -i hadolint/hadolint:v2.12.0 < Dockerfile` |
| 6 | Build image | `docker build -t campus-events:ci .` |

Commit only the workflow. Keep the commit local until the prepared fault is ready.

## Task 2: Prove the pipeline stops and recovers

From the root, apply the fault and show the change from `0` to `1` in `events.js`:

```bash
(cd Build-Lint-and-Test-in-CI/starter && bash scripts/prepared-failure.sh)
git diff -- Build-Lint-and-Test-in-CI/starter/events-api/events.js
```

Commit only that edit and push to your practice branch. Under **Runs**, include the failed hosted Actions link, branch and push commit, the `0` to `1` change, and proof that the seat-count test failed and both lint and build were skipped.

Restore only `Build-Lint-and-Test-in-CI/starter/events-api/events.js`. If the failure commit is still `HEAD`, use the following commands. Otherwise use the known-good commit ID in place of `HEAD^`:

```bash
git restore --source=HEAD^ -- Build-Lint-and-Test-in-CI/starter/events-api/events.js
git diff --name-only
git diff -- Build-Lint-and-Test-in-CI/starter/events-api/events.js
```

Capture the restore and diff checks, showing that only `events.js` changed and the minimum is back to `0`. Commit only that file and capture the recovery commit and push to the same practice branch. Add the second hosted Actions link and evidence that the new commit passes both tests and Hadolint, and successfully builds `campus-events:ci`.

## Submit

Upload one PDF with **Workflow** and **Runs** and include your repository link. Keep the captures readable. Explain why the failed test stopped the first job, why lint and build were skipped, and why that push produced no image. Do not show credentials.
