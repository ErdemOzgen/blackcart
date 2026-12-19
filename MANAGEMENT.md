# Offline management profile

The default profile runs only a locally built management binary. From blackdagger use `make linux-management` and copy blackdagger-linux into the Blackcart context when building there. Select the matching GOARCH. Supply a random, unique, single-line password of at least 32 characters in access.local, outside version control and readable only by the owner and the container service identity. Use the local management login. The loopback port is 8080. Use `docker compose build` then `docker compose up --pull never`. No remote image, installer, scheduler, shell or terminal is required. The named workspace volume holds /data, including definitions, history, suspension and inventory. Old optional profiles are retired.

The operations owner stops the old services, snapshots data separately from grants, replaces the access secret, rotates any old terminal, notification and API credentials with their respective issuers, then recreates management. Verify a new session works, the retired identity returns 401 and old sessions have expired. Rehearse restore in a fresh volume, keeping current credentials separate. Repeat both authentication checks. Never restore credential files with history. For v1 use BLACKDAGGER_IS_AUTHTOKEN and BLACKDAGGER_AUTHTOKEN outside the backup. Restrict v1 to permitted clients on loopback. Keep old data unchanged for rollback. Never restart retired terminal or publisher services.

See the [shared Compose guide](../blackdagger/docs/source/docker-compose.rst) for architecture, storage and health checks. The [migration guide](../blackdagger/docs/source/components/storage.rst) describes which Classic fields survive import. The portable service has no v1 endpoint. The v1 settings above belong to a separate Classic deployment.

## System Terminal

**System Terminal** displays live GoTTY output in the BlackDagger workspace. It shows runtime metrics for the management process in the container and scoped workflow counts. It accepts no keyboard input and opens no extra ports or windows.

Build the matching management binary and validate the optional overlay with `docker compose -f docker-compose.yml -f docker-compose.system-terminal.yml config --quiet`. Use both files when building and starting the same management project. The overlay sets `BLACKDAGGER_GOTTY_ENABLED=true`. Optionally mount a separate mode-0600 administrator secret at `/run/secrets/admin_access` to isolate `admin` sessions (30m max / 5m idle) from regular operator sessions. Sign in and open **System Terminal**. Omit the override when recreating the service to disable it. Preserve the named volume.

See the [shared System Terminal guide](../blackdagger/docs/source/components/system-terminal.rst) for the application and client requirements. Do not mount a host socket or republish the management port.
