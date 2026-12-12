# Run Your Stack with Docker Compose

> Draft for review. This README is not an approved replacement for the published assessment.

## What you will learn

Describe, validate and run an application and PostgreSQL stack.

## Problem

A teammate needs a repeatable local setup that keeps database data.

## Prerequisites

Docker Engine with Compose v2, Bash and curl. Allow time to set up before starting; the 20–30 minute completion target has not been tested.

## Starter project

The starter contains a Compose skeleton, seed data and dummy configuration template. From this assignment folder run `cd starter`.
```bash
cp .env.example .env
mkdir -p secrets
printf 'DUMMY_PRACTICE_ONLY\n' > secrets/db_password.txt
docker volume create campus-student-data
```
Use this dummy value only; do not show the file contents.

## Task 1

Read `compose.yaml` and `src/config.js`. Replace the three TODOs in the app service using the supplied files. Run `docker compose -p sw-s1-compose config --quiet` to validate the configuration.

## Task 2

Start with `docker compose -p sw-s1-compose up -d --build --wait`, then run `docker compose -p sw-s1-compose ps` and request the `/ready` and `/api/events` endpoints at the host port in `.env`. Check that the response includes database-backed sample data. Stop the stack without deleting the volume.

## Expected output

Compose validation succeeds, the database is healthy, `/ready` reports the database is up and `/api/events` returns sample rows.

## Verification checklist

- Complete both tasks using your own starter.
- Compare the relevant output with the expected result above.
- Check the evidence is readable and contains no real secrets.

## Screenshot and PDF evidence

Proposed evidence after approval: Show your Compose changes and validation result; show service status and both response checks. Do not expose the local password. Put your evidence and captions in one PDF. Until the revised assessment is approved and published, follow the existing learning-platform requirements instead.

## Cleanup

Run `docker compose -p sw-s1-compose down`. Do not add `-v`. The external `campus-student-data` volume remains.

## Common issues and troubleshooting

If the port is occupied, change only your local `HOST_PORT` in `.env`. If startup fails, inspect `docker compose -p sw-s1-compose logs` without exposing secrets.
