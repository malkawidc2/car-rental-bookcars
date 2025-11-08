# Architecture

## Monorepo Structure
- `backend/`: Node.js + Express API (TypeScript, MongoDB, Sentry optional).
- `frontend/`: Customer web app (Vite + React + MUI + custom env config).
- `admin/`: Admin dashboard (Vite + React + scheduler component).
- `mobile/`: Expo React Native client sharing helpers/types.
- `packages/`: Shared TypeScript libraries (`bookcars-types`, `bookcars-helper`, etc.).
- `__scripts__/`, `__services__/`, `__config__/`: Deployment scripts, systemd units, nginx config.

## Backend Layers
- `src/app.ts`: Express middleware stack (security headers, compression, CDN static).
- `src/routes/*`: Route registrations per domain using config route names.
- `src/controllers/*`: Business logic with localization and file/CDN handling.
- `src/models/*`: Mongoose schemas with TTL and indexes.
- `src/utils/*`: Helpers for DB, auth, mailing, logging.
- `src/config/env.config.ts`: Centralized env parsing with BC_* variables.

## Frontend/Admin
- Vite + React, Material UI, React Hook Form, React Router.
- Services under `src/services` encapsulate API calls via Axios instance with env host.
- Localization in `src/lang`, models/types re-exported from `:bookcars-types`.

## Mobile
- Expo-managed workflow, TypeScript builds gated via `npm run ts:build` before start/build.
- Shares configurations, services, and localization for consistency.

## DevOps
- Docker compose defines Mongo, mongo-express, and app containers.
- Pre-commit hook orchestrates lint/type/size checks per project (optionally inside Docker).
- GitHub Actions for build/test/containerize/coverage.
