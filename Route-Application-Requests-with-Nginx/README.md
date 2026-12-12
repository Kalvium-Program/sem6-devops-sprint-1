# Route Application Requests with Nginx

> Draft for review. This README is not an approved replacement for the published assessment.

## What you will learn

Configure a reverse proxy and diagnose a broken upstream route.

## Problem

The app must be reached through Nginx, but a later port change breaks the route.

## Prerequisites

Docker Engine with Compose v2, Bash and curl. Allow time to set up before starting; the 20–30 minute completion target has not been tested.

## Starter project

The starter contains an app, Compose file and incomplete `nginx/nginx.conf`. From this assignment folder run `cd starter`. Read the app port in `compose.yaml`.

## Task 1

Complete the TODOs in `nginx/nginx.conf`, using the application service name and internal port. Start with `docker compose -p sw-s1-proxy up -d --build`, validate with `docker compose -p sw-s1-proxy exec nginx nginx -t`, and request `http://127.0.0.1:8091/api/events`. Do not publish the app service directly.

## Task 2

In `compose.yaml`, change the app port from `5000` to `5050` and recreate the app with `docker compose -p sw-s1-proxy up -d app`. Request the same URL and inspect `docker compose -p sw-s1-proxy logs nginx app`. Correct the upstream in `nginx/nginx.conf`, then validate and reload:
```bash
docker compose -p sw-s1-proxy exec nginx nginx -t
docker compose -p sw-s1-proxy exec nginx nginx -s reload
sleep 1
curl --noproxy '*' -i http://127.0.0.1:8091/api/events
```
Explain the mismatch.

## Expected output

The first request succeeds, the prepared port mismatch gives a 502, and the request succeeds after the upstream is corrected.

## Verification checklist

- Complete both tasks using your own starter.
- Compare the relevant output with the expected result above.
- Check the evidence is readable and contains no real secrets.

## Screenshot and PDF evidence

Proposed evidence after approval: Show the initial working route; show the 502 and relevant log, then the corrected configuration and recovered response. Put your evidence and captions in one PDF. Until the revised assessment is approved and published, follow the existing learning-platform requirements instead.

## Cleanup

Run `docker compose -p sw-s1-proxy down`.

## Common issues and troubleshooting

If Nginx stops at startup, check the TODOs and `docker compose -p sw-s1-proxy logs nginx`. Wait briefly after reloading before retrying.
