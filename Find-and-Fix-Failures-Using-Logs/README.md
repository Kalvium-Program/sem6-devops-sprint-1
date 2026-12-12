# Find and Fix Failures Using Logs

> Draft for review. This README is not an approved replacement for the published assessment.

## What you will learn

Use logs to diagnose a service failure and verify one targeted fix.

## Problem

An inventory request fails even though the services appear to be running.

## Prerequisites

Docker Engine with Compose v2, Bash and curl. Allow time to set up before starting; the 20–30 minute completion target has not been tested.

## Starter project

The starter provides an intentionally misconfigured practice stack using dummy data. From this assignment folder run `cd starter` and `docker compose -p sw-s1-logs up -d --build --wait`.

## Task 1

Request `http://127.0.0.1:8092/api/inventory` with `curl -i`. Inspect timestamped proxy, app and database logs with `docker compose -p sw-s1-logs logs --timestamps`. Identify the line that points to the cause rather than only the symptom.

## Task 2

Make the single configuration correction in `compose.yaml` that the logs support. Apply it with `docker compose -p sw-s1-logs up -d`, then repeat the same request. Briefly explain the mismatch and the result.

## Expected output

The original request returns HTTP 500; after the targeted correction the same request returns HTTP 200 and a JSON inventory list.

## Verification checklist

- Complete both tasks using your own starter.
- Compare the relevant output with the expected result above.
- Check the evidence is readable and contains no real secrets.

## Screenshot and PDF evidence

Proposed evidence after approval: Show the failing request and causal log; show the configuration change and successful retry. Add one short explanation. Put your evidence and captions in one PDF. Until the revised assessment is approved and published, follow the existing learning-platform requirements instead.

## Cleanup

Run `docker compose -p sw-s1-logs down`. Do not delete other projects or volumes.

## Common issues and troubleshooting

If logs show only startup messages, make the failing request again before reading logs. A plain `restart` does not apply changed Compose configuration.
