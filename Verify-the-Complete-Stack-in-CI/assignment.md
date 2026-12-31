# Assignment: Check the Whole Campus Events Stack in CI

Unit tests do not prove that Nginx, the app and PostgreSQL work together. Complete a Compose smoke check in your existing [Sprint 1 fork and clone](https://github.com/Kalvium-Program/sem6-devops-sprint-1). Docker Desktop is optional: the assignment runs on GitHub. No PR or merge is required.

## Task 1: Complete the workflow

Check that your tree is clean, `origin` is your fork, and Actions is enabled. Start from clean `main` and run `git switch -c stack-practice`. Use a fresh branch name consistently if that name is taken.

Copy `Verify-the-Complete-Stack-in-CI/starter/workflow-template/stack-check.yml` to `.github/workflows/campus-events-stack.yml` at the repository root. Limit `push` to your practice branch and these two path filters: `Verify-the-Complete-Stack-in-CI/starter/**` and `.github/workflows/campus-events-stack.yml`. Remove `pull_request`. Under job `defaults.run`, use `working-directory: Verify-the-Complete-Stack-in-CI/starter`.

Complete the TODOs using the lesson:

- Set job-level `DB_PASSWORD: ci-only-not-secret` and `COMPOSE_PROJECT_NAME: campus-events-ci`. Label the password as dummy data. Use `actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1`, `contents: read` under `permissions`, and `ubuntu-24.04`.
- Start with `docker compose up -d --build --wait --wait-timeout 120`. Make a bounded request through Nginx to `http://127.0.0.1:8095/api/events` with curl `--fail` and `--max-time 10`.
- Use `if: failure()` on both diagnostic steps. Show container status, save timestamped logs from all services to `compose-logs.txt` and print app and proxy logs. Upload `compose-logs` for 7 days with `actions/upload-artifact@cf430e030ddbb5b0abf93d22962f4752f3646cd9`. `uses:` steps do not inherit the shell working directory: set the artifact path to `Verify-the-Complete-Stack-in-CI/starter/compose-logs.txt`.
- Use `if: always()` on the final step, `docker compose down --remove-orphans`, so cleanup runs after success or failure.

Capture the complete root YAML under **Workflow** and commit it locally.

## Task 2: Diagnose and recover on the same branch

From the root, run `bash Verify-the-Complete-Stack-in-CI/starter/scripts/prepared-failure.sh`. If the starter prints an older instruction to open a pull request, ignore it. Check that only the app's `PGPORT` changes from 5432 to 5433. Commit the change and push with `git push -u origin stack-practice` (use your branch name if different). Confirm **Start** passes but **Smoke test** fails with HTTP 500. Find the app log for `db:5433`, the uploaded artifact and the successful cleanup. Save the run link.

Restore only `Verify-the-Complete-Stack-in-CI/starter/compose.yaml` from `HEAD^` if the failure commit is still `HEAD`; otherwise use the known-good commit. Use `git diff --name-only` and `git diff -- Verify-the-Complete-Stack-in-CI/starter/compose.yaml` to show only the app's port changed back from 5433 to 5432. Commit only that file and push to the same branch. Confirm the new run returns the events list, skips both failure-log steps and still stops the stack. Save the run link.

## Submit

Upload one PDF under 2 MB. Use **Workflow** and **Runs** sections. Include your repository link, two hosted run links, the branch and commit for each run, the fault and matching service log, and the recovery and cleanup results. Add a caption explaining the port mismatch and why the log steps were skipped after the fix. Crop unrelated content and omit real credentials.
