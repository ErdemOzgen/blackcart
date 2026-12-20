# Blackcart · Container Operations & Credential Hardening

This profile runs only the locally compiled unified **BlackDagger v3** (`3.0.0-local`) Linux binary inside a minimal non-root (`UID 65532`) scratch container. No remote image pulls, external installers, schedulers, or interactive shells are included.

## Build & Run

1. From `blackdagger`, compile `blackdagger-linux` for your Docker engine architecture (`GOARCH=arm64 make linux-management` or `GOARCH=amd64`) and copy it into this directory.
2. Create an owner-only `access.local` file (outside version control) containing a single random high-entropy line of at least 32 characters, readable by the container service identity.
3. Build and start locally on loopback (`127.0.0.1:8080`):

```sh
docker compose build
docker compose up --pull never
```

All workspace definitions, history, suspension flags, Wiki runbooks, and inventory live inside the named `/data` volume—never baked into container layers. See the [Docker Compose guide](../blackdagger/docs/source/docker-compose.rst) and [Classic migration guide](../blackdagger/docs/source/components/storage.rst) for volume backup and migration details.

## Credential Rotation & Restore

Before upgrading from legacy deployments:

1. Stop retired services and back up `/data` separately from credentials and grants.
2. Replace `access.local` (and any legacy terminal, notification, or API tokens with their issuers) and start the new container.
3. Confirm new sessions succeed (`200`), retired credentials fail (`401`), and prior grants are expired.
4. Test restoration into a fresh volume without restoring old credential files alongside workspace history. Keep retired terminal and publisher services permanently stopped.

## System Terminal

**System Terminal** streams live read-only GoTTY runtime metrics and workspace counts directly inside BlackDagger without opening extra ports, iframes, or a host shell.

To enable it alongside the default Compose profile:

```sh
docker compose -f docker-compose.yml -f docker-compose.system-terminal.yml config --quiet
docker compose -f docker-compose.yml -f docker-compose.system-terminal.yml build
docker compose -f docker-compose.yml -f docker-compose.system-terminal.yml up --pull never
```

The overlay sets `BLACKDAGGER_GOTTY_ENABLED=true`. Mount a separate mode-`0600` secret at `/run/secrets/admin_access` to enforce dedicated administrator separation (`admin`, 30m max / 5m idle sessions, remote revocation, and sanitized audit logs). Omit the overlay and recreate the container to disable it while keeping `/data` intact.

See the [System Terminal guide](../blackdagger/docs/source/components/system-terminal.rst) for complete security boundaries. Never mount a host Docker socket or expose the loopback port publicly.
