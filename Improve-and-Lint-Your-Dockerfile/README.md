# Improve and Lint Your Dockerfile

> Draft for review. This README is not an approved replacement for the published assessment.

## What you will learn

Improve build context, caching, non-root execution and lint without breaking the app.

## Problem

An image works but includes unnecessary build inputs, rebuilds dependencies and runs as root.

## Prerequisites

Docker Engine with Compose v2, Bash and curl; internet access to pull the pinned lint image. Allow time to set up before starting; the 20–30 minute completion target has not been tested.

## Starter project

The starter provides an existing Dockerfile, a context audit, a pinned lint script and the image contract. From this assignment folder run `cd starter`; read `docs/image-contract.md`.

## Task 1

Edit `.dockerignore` and `Dockerfile` as described in the contract. Run `bash scripts/make-context-fixtures.sh` then `bash scripts/audit-context.sh`. Build twice, changing only a source comment between builds:
```bash
docker build --progress=plain -t sw-s1-image-improved:v1 .
# Add a comment to src/server.js, then run the same build again.
docker build --progress=plain -t sw-s1-image-improved:v1 .
```
Inspect the second build for the cached dependency installation.

## Task 2

Use the supplied non-root user and fix the prepared lint warning. Run `bash scripts/lint-dockerfile.sh`, then build and start your image:
```bash
docker build -t sw-s1-image-improved:v1 .
docker run -d --name sw-s1-image-improved -p 127.0.0.1:8084:3000 sw-s1-image-improved:v1
docker inspect -f '{{.Config.User}}' sw-s1-image-improved
curl --noproxy '*' -i http://127.0.0.1:8084/health
```
Do not alter the lint configuration, audit scripts or application behaviour.

## Expected output

Context audit passes, the dependency step is cached on the second build, lint passes, the configured user is `node`, and `/health` returns HTTP 200.

## Verification checklist

- Complete both tasks using your own starter.
- Compare the relevant output with the expected result above.
- Check the evidence is readable and contains no real secrets.

## Screenshot and PDF evidence

Proposed evidence after approval: Show the context audit and cached dependency step; show the lint result, configured user and health response. Explain why the dependency layer was reused. Put your evidence and captions in one PDF. Until the revised assessment is approved and published, follow the existing learning-platform requirements instead.

## Cleanup

Run `docker rm -f sw-s1-image-improved` to remove your practice container. Do not delete unrelated images, volumes or local files.

## Common issues and troubleshooting

Use a fresh source-comment change for the second build. If Docker reports a name or port conflict, inspect your own resources first.
