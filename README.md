# DevOps sprint assignments — draft, not for student delivery

This is a local working draft. Assessment scope, evidence requirements, CI design and several source conflicts are still awaiting approval. Do not submit this draft in place of the published assessment.

## Intended student workflow after approval

1. Fork the approved repository on GitHub. Clone your own fork with `git clone <your-fork-url>` and enter the folder with `cd sem6-devops-sprint-1`.
2. Open the folder matching your assignment title. Read its README and use its `starter/` folder. Each starter is intended to be independent of other assignments.
3. Prepare Git, Bash and curl. On Windows use WSL2 Ubuntu unless your mentor confirms another shell. Install Node.js 22 LTS for terminal work and Docker Desktop with Compose v2 for container labs. Internet is needed to install packages and pull images.
4. Capture the evidence requested by the **approved published assessment** and upload the PDF to the learning platform. This draft does not supersede current requirements. Never include real credentials or sensitive data.
5. Stop only resources created for your exercise. Do not use `docker system prune` or `docker compose down -v`. A volume can hold data even after containers stop; ask your mentor before deleting it.

CI exercises need a root-level GitHub Actions design and a tested no-PR workflow. No CI workflows are active in this draft. Docker labs and fresh-fork setup have not been tested here.

## Assignment folders

- [Use the Terminal to Inspect an Application](Use-the-Terminal-to-Inspect-an-Application/README.md)
- [Track and Review DevOps Changes](Track-and-Review-DevOps-Changes/README.md)
- [Build Your Application Image](Build-Your-Application-Image/README.md)
- [Improve and Lint Your Dockerfile](Improve-and-Lint-Your-Dockerfile/README.md)
- [Keep Data When Containers Change](Keep-Data-When-Containers-Change/README.md)
- [Run Your Stack with Docker Compose](Run-Your-Stack-with-Docker-Compose/README.md)
- [Connect Services on the Compose Network](Connect-Services-on-the-Compose-Network/README.md)
- [Protect and Restore PostgreSQL Data](Protect-and-Restore-PostgreSQL-Data/README.md)
- [Route Application Requests with Nginx](Route-Application-Requests-with-Nginx/README.md)
- [Find and Fix Failures Using Logs](Find-and-Fix-Failures-Using-Logs/README.md)
- [Write a Repeatable Health Check Script](Write-a-Repeatable-Health-Check-Script/README.md)
- [Create Your First CI Workflow](Create-Your-First-CI-Workflow/README.md)
- [Build Lint and Test in CI](Build-Lint-and-Test-in-CI/README.md)
- [Verify the Complete Stack in CI](Verify-the-Complete-Stack-in-CI/README.md)
- [Roll Back Safely and Write the Runbook](Roll-Back-Safely-and-Write-the-Runbook/README.md)
