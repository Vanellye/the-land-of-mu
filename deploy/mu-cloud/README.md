# MŬ Cloud hosting work-round

Status date: 2026-12-01

This document records the deployment boundary for The Land of MŬ. It is a plan and implementation contract, not proof that the remote services have been installed.

## Existing systems

- Production source: this repository.
- Public listening room: the existing Vercel/GitHub Pages listening site.
- Private review and evidence ledger: The Land of Mu — Review Ledger (Floot).
- Runtime control plane: AshShow Innovation Lab, which already has a server-side Fly.io Sprites adapter and the `SPRITES_TOKEN` credential connected in Floot.
- Runtime bridge: a restricted Floot app-to-app connection request from the review ledger to AshShow. The owner must confirm that request before the apps can call each other.

The Fly.io token remains in AshShow's server-side secret store. It must never be copied into this repository, Termux files, browser code, a public endpoint, or chat.

## Deployment sequence

1. Confirm the Floot app connection request from The Land of Mu Review Ledger to AshShow Innovation Lab. The requested functions are limited to reading a sanitized Sprite inventory and creating a private Sprite.
2. Publish AshShow after the connection is confirmed, then publish the review ledger. The ledger's runtime panel is administrator-only.
3. Inspect the existing Fly.io organization and available Sprite inventory. Do not create a second Sprite if an appropriate existing runtime is available.
4. If a new runtime is needed, create it only from the administrator action in the ledger. Sprite URL access must remain authenticated (Fly `sprite` access mode).
5. Before installing storage or streaming services, verify the Sprite's operating-system image, persistent storage support, process supervision, outbound networking, and service/port model. Do not assume Docker or a systemd service manager is available.
6. Install and validate Nextcloud as the private file and collaboration layer, with its database and cache separated from user media.
7. Install and validate Navidrome as the audio streaming layer. Point its read-only music library at the approved public-release directory; never stream directly from the private production working tree.
8. Configure HTTPS, authentication, backup and restore tests. Only then bind the approved listening-room links or custom domain.
9. Keep rights clearance, human listening review, and release authorization as separate gates. A verified review is not permission to publish a recording.

## Data layout contract

Use persistent storage, not the Sprite's disposable working directory, for all durable state. Proposed logical paths (adapt to the verified host's supported mount layout):

- `/data/nextcloud` — Nextcloud application data and user uploads.
- `/data/database` — database files and backups.
- `/data/cache` — cache state, if persistence is required by the chosen service.
- `/data/navidrome` — Navidrome database and configuration.
- `/data/music/releases` — approved, immutable audio releases only.
- `/data/backups` — encrypted, independently stored backups.

Do not expose `/data/production`, source repositories, private reviewer notes, credentials, or unapproved masters to the public music player.

## Security and operating rules

- Keep Fly.io credentials server-side in AshShow.
- Keep Sprite URLs authenticated until an explicit, separate public-release decision.
- Use least-privilege service accounts and separate storage paths for source, staging, approved releases, and backups.
- Do not place passwords, tokens, signing keys, or private URLs in Git.
- Require explicit administrator confirmation for billable runtime creation.
- Record runtime creation in the review ledger's append-only audit chain.
- Test backup restoration, not only backup creation.
- No automatic DNS changes, repository writes, audio publication, or fund movement are part of this work-round.

## Termux is a separate workstation

Termux is used for repository inspection, audio rendering, local staging and checksum generation. It is not the cloud server and does not receive the Fly.io token.

See [termux-bootstrap.sh](./termux-bootstrap.sh) for the local setup. Pushes, production releases, and uploads remain separate owner-approved actions.
