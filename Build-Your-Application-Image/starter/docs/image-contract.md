# Image contract

Use `node:22-bookworm-slim`, the tested base family. It includes Node and npm; the host only needs Docker and Git.

- Working directory: `/app`.
- Dependency inputs: root `package.json` and `package-lock.json`.
- Install locked production dependencies with `npm ci --omit=dev` during build.
- Required runtime source: `src/`.
- Startup from the working directory: `node src/server.js`.
- App listens on container port 3000. Publish host loopback port 8083, or another available host port.
- Expected `/health`: HTTP 200 and `{"status":"ok"}`.

This is the full reference server. Only /health is tested today. Database-backed routes need PostgreSQL and are not part of this exercise.

No Dockerfile build-argument secrets, credentials, database setup or CI required. Do not change application code or remove the lockfile. Faster rebuilds and a non-root user come in the next session.
