# Progress Log

- 2025-11-08: Initialized memory bank and captured high-level project overview, requirements, architecture, and shadcn context.
- 2025-11-08: Added local `.env` files for backend, frontend, and admin with development-safe defaults and Windows CDN paths.
- 2025-11-08: Attempted to start `docker compose -f docker-compose.dev.yml up -d mongo mongo-express`; Docker Desktop not running (`open //./pipe/dockerDesktopLinuxEngine`).
- 2025-11-08: Installed dependencies via `npm install` in `backend`, `frontend`, and `admin`.
- 2025-11-08: Ran `npm run dev` in backend; nodemon crashed because MongoDB connection to 127.0.0.1:27018 was refused (database offline).
- 2025-11-08: Added `start.ps1` to clean conflicting dev processes, launch backend/admin/frontend dev servers in separate PowerShell windows, and open the frontend URL.
- 2025-11-08: Fixed PowerShell parsing errors in `start.ps1` (variable reference issues and WorkingDirectory parameter).
- 2025-11-08: Ran `start.ps1`; frontend/admin launched but backend fails to start because MongoDB is offline. Console errors show `ERR_CONNECTION_REFUSED` on localhost:4002.
