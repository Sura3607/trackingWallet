# Working on trackingWallet

## Overview

trackingWallet builds on ezBookkeeping to provide a self-hosted personal finance application. Users can record income and expenses, transfer money between accounts, manage multiple accounts, and view reports. The Go backend provides the API and supports SQLite, MySQL, and PostgreSQL. The Vue 3 and TypeScript frontend uses Vite and has separate desktop and mobile interfaces.

Run the commands in this guide from the repository root, which contains `go.mod` and `package.json`. The `origin` remote points to trackingWallet and `upstream` points to ezBookkeeping. The Go module path is `github.com/mayswind/ezbookkeeping` regardless of the checkout directory name.

When using Codex, follow the [codex-implement skill](.agents/skills/codex-implement/SKILL.md) for feature implementation or when invoked as `$codex-implement`.

## Reusing scripts across sessions

Check the repository for an existing command or script before writing one. When a script is useful across sessions, save it in version control. Put a short command or snippet under the relevant heading in this guide or in existing task documentation. Save longer or multi-step scripts as runnable files alongside related tooling and link to them from the relevant documentation. Record how to run them, where to run them from, and any required tools or inputs. Use parameters or environment variables for machine-specific settings and credentials.

## Repository layout

| Path | Purpose |
| --- | --- |
| `trackingWallet.go`, `cmd/` | CLI entry point, application initialization, command registration, and web server routes. |
| `pkg/api/`, `pkg/services/` | HTTP handlers and backend business logic. |
| `pkg/models/`, `pkg/datastore/` | Data models and database access. |
| `src/views/`, `src/components/` | Vue screens and components. The `desktop/` and `mobile/` directories contain the corresponding interfaces. |
| `src/stores/`, `src/models/`, `src/router/` | Client-side state, models, and routing. |
| `src/locales/`, `src/styles/` | Translations and styles. |
| `conf/trackingWallet.ini`, `templates/`, `public/` | Default configuration, server-side templates, and static assets. |
| `testdata/` | Test fixtures, including transaction imports in several file formats. |
| `skills/trackingWallet/` | Instructions and scripts for working with the application API. |
| `docker/`, `Dockerfile`, `.github/workflows/` | Container packaging and CI workflows. |

When changing a shared feature, check both interfaces in `src/views/`. If API payloads change, verify that the Go handlers and the client-side models and stores agree. Make interface changes in `src/` and rebuild to generate `dist/`.

## Building on Windows

Install Git. The backend requires the Go version specified in `go.mod` and GCC on `PATH` for CGO. The frontend requires Node.js and npm. ZIP packaging also requires `7z`. Each command below can run independently.

| Task | PowerShell command | Output |
| --- | --- | --- |
| Build the backend | `.\build.ps1 backend` | `trackingWallet.exe` |
| Build the frontend | `.\build.ps1 frontend` | `dist/` |
| Build and package the application | `.\build.ps1 package -Output trackingWallet.zip` | `trackingWallet.zip` |

The build script runs lint and tests by default. Frontend lint runs ESLint with `--fix`, which can modify source files. Packaging recreates the temporary `package/` directory. Run `.\build.ps1 -Help` for more options. On Linux or macOS, use `./build.sh package -o trackingWallet.tar.gz`.

## Running in development

1. Build the backend with `.\build.ps1 backend`. On the first run, create the runtime directories with `New-Item -ItemType Directory -Force data, storage, log`. Run `.\trackingWallet.exe server run` from the repository root. The backend listens on port 8080 by default.
2. Open a second terminal at the repository root. Run `npm ci` before the first run and whenever the lockfile changes. Run `npm run serve` to start Vite.
3. Open `http://localhost:8081`. Vite updates the interface as you edit source files and proxies API requests to the backend on port 8080 as configured in `vite.config.ts`.

To run the packaged application, extract the ZIP and run `.\trackingWallet.exe server run` from the extracted directory. Open `http://localhost:8080`.

## Local Docker on WSL

From PowerShell, use `wallet-docker.ps1` to control Docker Compose in the `docker-host` distribution. The app listens on loopback. With `restart: "no"`, start the app manually after Docker or the host restarts.

In the container, the executable runs at `/trackingWallet/trackingWallet`. Compose mounts `trackingwallet_data`, `trackingwallet_storage`, and `trackingwallet_logs` at `/trackingWallet/data`, `/trackingWallet/storage`, and `/trackingWallet/log`, respectively.

| Command | Effect |
| --- | --- |
| `.\wallet-docker.ps1 build` | Build the image from the current source. |
| `.\wallet-docker.ps1 start` | Start the built image at `http://localhost:8080`. Use `-Port 18080` if port 8080 is in use. |
| `.\wallet-docker.ps1 status` or `.\wallet-docker.ps1 logs` | Show the status or the last 100 log lines. |
| `.\wallet-docker.ps1 stop` | Stop the app. |
| `.\wallet-docker.ps1 remove` | Remove the container, Compose network, and project image. Data, attachments, and log volumes persist for the next run. |

After changing source files or running `remove`, run `build` followed by `start`. The Docker build uses the repository's CI mode, which skips live exchange-rate API calls by default. To test the external providers too, run `go test -count=1 ./pkg/exchangerates` on Windows.

## Running tests

| Scope | Command from the repository root |
| --- | --- |
| Backend and frontend | `npm run test:all` |
| Backend | `go test ./...` or `npm run test:backend` |
| One Go package | `go test ./pkg/services` |
| Frontend | `npm test` |

Run `npm ci` before the first frontend test run. The `test:all` script runs the Go suite first and runs Vitest if the Go suite passes. To run Vitest against a single file, use `npm test -- <path-to-test-file>`. To check TypeScript types separately, run `npx vue-tsc --noEmit`.
