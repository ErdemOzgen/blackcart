# Blackcart · Local Distribution & Offline Inventory

Blackcart packages the minimal, loopback-bound **BlackDagger v3** (`2.6.1-local`) management runtime for isolated Docker environments and provides local package inventory verification. Earlier bundled offensive toolkits and remote installers are retired; do not start historical images or reuse their credentials.

## What's New in v3

- **Minimal hardened default profile**: Single-process non-root (`UID 65532`) scratch container serving API v2 on loopback only, with runtime data stored strictly in the persistent `/data` volume and kept out of container image layers.
- **Opt-in System Terminal overlay with dedicated admin secret**: `docker-compose.system-terminal.yml` enables the read-only GoTTY telemetry and administration panel (`BLACKDAGGER_GOTTY_ENABLED=true`) and supports mounting an independent mode-`0600` administrator credential at `/run/secrets/admin_access` (30m max / 5m idle admin session policy, remote session revocation, and sanitized audit trail).
- **Offline inventory verification**: Schema-1 `inventory.json` verifies local package files against SHA-256 digests without downloading or executing external packages.

## Run the management image

The current handoff packages management **2.6.1-local** with API v2. Both Compose profiles (`docker-compose.yml` and `docker-compose.system-terminal.yml`) are verified on Linux ARM64. Match the compiled binary to your Docker engine architecture. See the [build matrix](../blackdagger/docs/source/components/build-matrix.rst) for verified digests and scope.

Follow [local setup and credential migration](MANAGEMENT.md). Build the reviewed Linux binary locally in `blackdagger`, copy it here as `blackdagger-linux`, and run `docker compose build` followed by `docker compose up --pull never`.

## Read inventory

[The checked-in inventory](inventory.json) uses schema 1 with an empty default component list. **Inventory** classifies local components as **Verified**, **Missing**, **Incompatible**, or **Unknown** by checking workspace files against declared platform metadata and SHA-256 digests. Opening **Inventory** never downloads or installs packages.

Run `make check` for local distribution validation. See the [English module guide](../blackdagger/docs/source/components/blackcart.rst) in the shared workspace.

## Work inside BlackDagger

**Terminal** accepts 17 workflow commands. **Diagnostics** opens on a selected run. For read-only GoTTY telemetry and dedicated administrator session/audit controls inside management, see [System Terminal](MANAGEMENT.md#system-terminal) (disabled by default; host OS shell execution remains disabled).
