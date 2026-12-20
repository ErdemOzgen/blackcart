# Blackcart · Hardened Docker Distribution & Offline Inventory

Blackcart packages the unified **BlackDagger v3** (`3.0.0-local`) Linux binary into a minimal, loopback-only scratch container and verifies local package inventories completely offline. Earlier bundled offensive toolkits and remote installers are permanently retired.

## Highlights

- **Single-process hardened container**: Runs only the unified `blackdagger-linux` binary as non-root (`UID 65532`), with dropped capabilities, a read-only root filesystem, loopback-only port binding (`127.0.0.1:8080`), and persistent workspace state strictly inside `/data`.
- **Dedicated Admin System Terminal overlay**: `docker-compose.system-terminal.yml` enables the read-only GoTTY telemetry and administration panel (`BLACKDAGGER_GOTTY_ENABLED=true`) and supports an independent mode-`0600` admin secret at `/run/secrets/admin_access` (30m max / 5m idle sessions, remote revocation, and sanitized audit records—with host OS shell disabled).
- **Offline SHA-256 inventory**: [inventory.json](inventory.json) (schema 1) classifies local workspace packages as **Verified**, **Missing**, **Incompatible**, or **Unknown** strictly against local digests—opening **Inventory** never downloads or installs anything.

## Quick Start (Docker Compose)

1. Build the unified Linux binary in `blackdagger` matching your Docker engine architecture (`GOARCH=arm64 make linux-management`, or `amd64` on x64 hosts) and copy `blackdagger-linux` into this directory.
2. Create a private mode-`0600` `access.local` file containing one random secret of at least 32 characters (outside version control).
3. Build and launch offline:

```sh
docker compose build
docker compose up --pull never
```

Open `http://127.0.0.1:8080` and sign in with your local access secret. For the full credential migration checklist and the opt-in System Terminal overlay, see [Container Operations & System Terminal](MANAGEMENT.md) and the [System Terminal section](MANAGEMENT.md#system-terminal).

## Verify & Explore

- Run `make check` to validate the local distribution configuration.
- Inspect verified Linux ARM64 digests and container test coverage in the [build matrix](../blackdagger/docs/source/components/build-matrix.rst).
- Read the [Blackcart module guide](../blackdagger/docs/source/components/blackcart.rst) for inventory schema details.
