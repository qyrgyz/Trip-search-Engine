# Trip Search Engine

## Architecture

- **Backend (`backend/`)**: Rust REST API built with `axum` and `tokio`, using `sqlx` for PostgreSQL access and `moka` for in-process caching.
- **Database**: PostgreSQL 16 with PostGIS.
- **Shared cache / state**: Valkey (Redis-compatible).
- **Client (`app/`)**: Flutter app using Riverpod and MVVM, organized feature-first.
- **Local infrastructure**: `docker-compose.yml` at the repo root runs PostgreSQL/PostGIS and Valkey.

## Hard rules

### Backend (Rust)

- Never use `.unwrap()` or `.expect()` in production handlers. Propagate every error through the central `AppError` type.
- All SQL queries must use `sqlx::query!` or `sqlx::query_as!` (compile-time verified) or parameterized bindings.
- Every async external HTTP call must enforce an explicit timeout.

### Client (Flutter)

- Widgets are strictly display-only.
- All filtering and API state lives in Riverpod ViewModels.

## Verification

Run these before declaring work done.

- Backend: `cd backend && cargo clippy --all-targets -- -D warnings && cargo test`
- Frontend: `cd app && flutter analyze && flutter test`
