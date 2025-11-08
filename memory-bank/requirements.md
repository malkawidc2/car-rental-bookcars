# Requirements

## Functional
- Manage suppliers, cars, locations, and parking spots via admin panel.
- Support customer signup/login, car search, booking, and payment workflows.
- Process payments through Stripe and PayPal, including deposit/full payment modes.
- Send transactional emails (activation, password reset, booking updates) with localization.
- Provide push notifications and scheduler for fleet availability.

## Non-Functional
- Multi-language support (en, fr, es) across backend and clients.
- Secure auth session management via signed cookies and JWTs.
- Resilient database operations with TTL cleanup and seeded defaults.
- Shared TypeScript packages ensure type safety across apps.
- Docker-based dev/prod environments with automated CI (lint/test/build).
