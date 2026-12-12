# Build Your Application Image

> Draft for review. This README is not an approved replacement for the published assessment.

## What you will learn

Write an image recipe and prove the app answers from a container.

## Problem

A teammate needs one repeatable way to package and start the events app.

## Prerequisites

Docker Engine or Docker Desktop, Bash and curl. Allow time to set up before starting; the 20–30 minute completion target has not been tested.

## Starter project

The starter contains the app, lockfile, image contract and an incomplete `Dockerfile`. From the assignment folder, run `cd starter`. Read `docs/image-contract.md` and `package.json` before editing.

## Task 1

Complete the six TODOs in `Dockerfile` using the supplied image contract. Build from the starter folder:
```bash
docker build -t sw-s1-image-practice:v1 .
```
Keep the lockfile and application code unchanged.

## Task 2

Start a container and request its health endpoint:
```bash
docker run -d --name sw-s1-image-practice -p 127.0.0.1:8083:3000 sw-s1-image-practice:v1
curl --noproxy '*' -i http://127.0.0.1:8083/health
```
Explain one instruction in your Dockerfile and why it is needed.

## Expected output

The image builds, the container starts and `/health` returns HTTP 200 and `{"status":"ok"}`. This check does not prove database readiness.

## Verification checklist

- Complete both tasks using your own starter.
- Compare the relevant output with the expected result above.
- Check the evidence is readable and contains no real secrets.

## Screenshot and PDF evidence

Proposed evidence after approval: Show the completed Dockerfile and build result; show the running container and health response. Add your one-line explanation. Put your evidence and captions in one PDF. Until the revised assessment is approved and published, follow the existing learning-platform requirements instead.

## Cleanup

Remove only your practice container: `docker rm -f sw-s1-image-practice`. Keep or remove your own image as your mentor instructs.

## Common issues and troubleshooting

If the port or container name is already in use, inspect your own resources and ask your mentor before changing or removing anything.
