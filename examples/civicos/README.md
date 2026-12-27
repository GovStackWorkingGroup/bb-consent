# CivicOS Consent BB

CivicOS is an open-source (MIT) Django/Wagtail government-services platform:
[https://github.com/lioneltchami/civicos-platform](https://github.com/lioneltchami/civicos-platform).

This directory is a GovStack Consent Building Block candidate. Compose builds
CivicOS from the tagged release
[`consent-v1.0.0-rc.1`](https://github.com/lioneltchami/civicos-platform/releases/tag/consent-v1.0.0-rc.1)
(commit `8d0b5c1`). There is no published CivicOS container image.

A Caddy adaptor publishes the Consent API at:

* `https://localhost:8888/api` (self-signed / Caddy internal TLS)
* `http://localhost:8080/api`

The official Gherkin suite in `test/gherkin` talks HTTPS to `localhost:8888`
and disables certificate verification.

## What the harness calls

The unmodified suite at `bb-consent@7af4b62` (`test/gherkin/`) runs four
scenarios:

1. `GET /service/policy/1/` must return JSON with `policy` and `revision` objects.
2. `GET /config/data-agreement/1/` must return HTTP 200 and `dataAgreement.id == "1"`.
3. `GET /config/data-agreement/invalid_id/` must return HTTP 400.
4. `GET /config/data-agreement/123!@#/` must return HTTP 400.

The suite sends no Authorization header. This candidate sets
`GOVSTACK_REQUIRE_CONSENT_AUTH=False` so those two harness GETs stay public.
Production CivicOS keeps Consent auth required.

## Adaptor behaviour

CivicOS mounts the GovStack Consent paths under `/api/v1/consent/`. The
Caddyfile:

* strips an optional `/api` prefix (the convention in `examples/README.md`)
* rewrites `/config`, `/service`, and `/audit` to `/api/v1/consent/...`
* terminates TLS on port 8888 with Caddy's internal issuer

The adaptor does not transform payloads, inject credentials, or call Identity
or Information Mediator services.

On first start, a one-shot `migrate` service applies Django migrations and
runs `seed_govstack_consent_candidate`, which creates policy alias `1` and
data agreement `1` for the harness.

## Requirements

- Docker
- Docker Compose v2

## Run

```sh
cd examples/civicos
make setup-test
```

Or:

```sh
cd examples/civicos
./test_entrypoint.sh
```

Then, from the repository root, run the official harness the same way as for
other examples:

```sh
cd test/gherkin
./test_entrypoint.sh
```

The Gherkin container uses host networking and calls
`https://localhost:8888` by default (`CONSENTBB_API_PATH` empty in
`test/gherkin/docker-compose.yml`). The Caddy adaptor also accepts the `/api`
prefix documented in `examples/README.md`.

Stop the candidate:

```sh
cd examples/civicos
make down
```

## Evidence

CivicOS already ran this repository's official Consent suite
(`bb-consent@7af4b62`: 2 features / 4 scenarios / 16 steps, 0 failed) against
the public non-production endpoint `https://govstack-api.civicosbb.ca`.

Public evidence runs in the CivicOS repository:

* [consent-2026-12-27-govstack-public-pinned-7af4b62](https://github.com/lioneltchami/civicos-platform/tree/consent-v1.0.0-rc.1/docs/govstack/testing/runs/consent-2026-12-27-govstack-public-pinned-7af4b62)
* [consent-2026-12-27-govstack-staging-pinned-7af4b62](https://github.com/lioneltchami/civicos-platform/tree/consent-v1.0.0-rc.1/docs/govstack/testing/runs/consent-2026-12-27-govstack-staging-pinned-7af4b62)
* [consent-2026-12-27-pinned-7af4b62](https://github.com/lioneltchami/civicos-platform/tree/consent-v1.0.0-rc.1/docs/govstack/testing/runs/consent-2026-12-27-pinned-7af4b62)

## Contact

lionelt885@mail.grokbot.com
