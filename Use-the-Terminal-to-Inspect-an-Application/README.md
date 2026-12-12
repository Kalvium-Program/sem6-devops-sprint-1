# Use the Terminal to Inspect an Application

> Draft for review. This README is not an approved replacement for the published assessment.

## What you will learn

Inspect a project, call its health endpoint and repair a failing check.

## Problem

A health check cannot reach a running events preview. Find the mismatch and prove your fix.

## Prerequisites

Node.js 22 LTS, npm, Bash and curl. Allow time to set up before starting; the 20–30 minute completion target has not been tested.

## Starter project

The starter contains a liveness-only Node preview, dummy logs and a probe with a deliberately incorrect port. It does not need Docker or PostgreSQL.

From this assignment folder:
```bash
cd starter
npm ci
node scripts/preview.js
```
Keep the preview running. Open another Bash terminal in the same `starter` directory.

## Task 1

Inspect `src/config.js` and `practice/sample.log`. Find the two `ERROR` lines using a pipe. Request the preview at `http://localhost:3000/health` with `curl`, and immediately record the exit code. Do not print a real environment file.

## Task 2

Run `bash scripts/probe.sh` and record the failure and exit code. Compare its URL with the preview address. Change only the dummy port in `practice/inspect.env`, then run the same probe again and record the result.

## Expected output

The direct health request returns HTTP 200 and `{"status":"ok"}`. The original probe fails; after your correction its output ends in `probe exit=0`.

## Verification checklist

- Complete both tasks using your own starter.
- Compare the relevant output with the expected result above.
- Check the evidence is readable and contains no real secrets.

## Screenshot and PDF evidence

Proposed evidence after approval: Show the filtered log and successful direct request; show the failing probe, the changed dummy setting and the successful rerun. Put your evidence and captions in one PDF. Until the revised assessment is approved and published, follow the existing learning-platform requirements instead.

## Cleanup

Stop the preview with Ctrl+C.

## Common issues and troubleshooting

If the preview cannot start, check whether port 3000 is occupied. If the probe unexpectedly succeeds before editing, another process may be using its configured port; do not stop someone else’s process.
