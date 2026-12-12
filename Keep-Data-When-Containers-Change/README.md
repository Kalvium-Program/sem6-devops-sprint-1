# Keep Data When Containers Change

> Draft for review. This README is not an approved replacement for the published assessment.

## What you will learn

Use a named volume and verify records survive container replacement.

## Problem

A replaced ledger container lost the records stored inside it.

## Prerequisites

Docker Engine and Bash. Allow time to set up before starting; the 20–30 minute completion target has not been tested.

## Starter project

The starter includes a small ledger, Dockerfile and storage contract. From this assignment folder run `cd starter`.

## Task 1

Build the image and create a practice volume:
```bash
docker build -t sw-s1-ledger:v1 .
docker volume create sw-s1-ledger-data
docker run -d --name sw-s1-ledger -v sw-s1-ledger-data:/data sw-s1-ledger:v1
docker exec sw-s1-ledger sh /usr/local/bin/ledger add ENTRY_BLUE_41
docker exec sw-s1-ledger sh /usr/local/bin/ledger read
docker inspect -f '{{.Id}}' sw-s1-ledger
```
Record the output and container ID.

## Task 2

Remove only that container, start a new container using the same named volume and read the record without adding it again:
```bash
docker rm -f sw-s1-ledger
docker run -d --name sw-s1-ledger -v sw-s1-ledger-data:/data sw-s1-ledger:v1
docker inspect -f '{{.Id}}' sw-s1-ledger
docker exec sw-s1-ledger sh /usr/local/bin/ledger read
```
Explain which operation would remove the volume and why a volume is not a backup. Do not delete the volume.

## Expected output

The container IDs differ and `ENTRY_BLUE_41` is present before and after replacement.

## Verification checklist

- Complete both tasks using your own starter.
- Compare the relevant output with the expected result above.
- Check the evidence is readable and contains no real secrets.

## Screenshot and PDF evidence

Proposed evidence after approval: Show both container IDs and record reads. Add a short explanation of container removal, volume deletion and backup. Put your evidence and captions in one PDF. Until the revised assessment is approved and published, follow the existing learning-platform requirements instead.

## Cleanup

Remove your container with `docker rm -f sw-s1-ledger`. Keep the volume; ask your mentor before deleting it.

## Common issues and troubleshooting

If the volume already contains old entries, use a different practice volume name consistently. Never remove an unfamiliar volume.
