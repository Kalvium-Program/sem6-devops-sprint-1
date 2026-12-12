# Connect Services on the Compose Network

> Draft for review. This README is not an approved replacement for the published assessment.

## What you will learn

Repair a Compose service connection and verify database-backed requests.

## Problem

The app starts but cannot read events from its database.

## Prerequisites

Docker Engine with Compose v2, Bash and curl. Allow time to set up before starting; the 20–30 minute completion target has not been tested.

## Starter project

The starter contains a two-service Compose stack with a deliberately incorrect database port. From this assignment folder run `cd starter`.
```bash
cp .env.example .env
mkdir -p secrets
printf 'DUMMY_PRACTICE_ONLY\n' > secrets/db_password.txt
docker compose -p sw-s1-network up -d --build --wait
```
Use dummy settings only; do not print the password file.

## Task 1

Request `/api/events` at the host port in `.env` and inspect the app logs with `docker compose -p sw-s1-network logs app`. Compare the app connection values in `compose.yaml` with the database service and its internal port. Correct the app connection and remove the unnecessary published database port.

## Task 2

Apply the changes using `docker compose -p sw-s1-network up -d`, then check service status and request `/ready` and `/api/events`. Explain why the original connection failed and why the database does not need a published host port.

## Expected output

The original database-backed request fails; after the fix `/ready` reports the database is up and `/api/events` returns sample events. Service status no longer shows a host port mapping for the database.

## Verification checklist

- Complete both tasks using your own starter.
- Compare the relevant output with the expected result above.
- Check the evidence is readable and contains no real secrets.

## Screenshot and PDF evidence

Proposed evidence after approval: Show the original failure and relevant log; show your configuration changes, service status and successful database-backed request. Add a short explanation. Put your evidence and captions in one PDF. Until the revised assessment is approved and published, follow the existing learning-platform requirements instead.

## Cleanup

Run `docker compose -p sw-s1-network down` without `-v`. Keep the volume.

## Common issues and troubleshooting

If host port 15432 is already in use, stop only your own conflicting practice stack or ask your mentor. Do not expose credentials.
