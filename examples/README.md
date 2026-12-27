# Example applications that implement the behaviours specified by this building block

Note that this same adaptor pattern (using Caddy) can be used to create adaptors
for any GovStack building block specification, and may be used to mock BB
endpoints that have not yet been developed.

## Candidates in this repository

- [`mock`](./mock/) — reference mock implementation used by `./dev.sh`
- [`igrantio`](./igrantio/) — iGrant.io Consent BB
- [`civicos`](./civicos/) — CivicOS Consent BB (`consent-v1.0.0-rc.1`)

## What is exposed

The application's docker-compose setup is expected to expose the following:

* `https://localhost:8888/api` - SSL-encrypted base API URL, certificate may be self-signed
* `https://localhost:8080/api` - Unencrypted API base URL

The test suites expect these endpoints,
however for demonstration purposes,
other qualities might also be added to the docker-compose setup.

## Prerequisites

You need to have Docker and Docker Compose up and running to be able to run this
repo. Install Docker and Docker Compose [here](https://docs.docker.com/).

After installing Docker, you may need to follow the steps
[here](https://docs.docker.com/engine/install/linux-postinstall/#manage-docker-as-a-non-root-user)
in order to execute Docker and Docker Compose without sudo.

## Configure

To set up an implementation of this bb, `cd` into that applications folder, copy
the example env, set your own secrets, then start up via docker compose.

- `cd << someApp >>`
- `cp .env.example .env`
- `vim .env` to change you secrets
- (Optionally `vim Caddyfile` to swap out the site address `localhost` for
  `http://136.164.122.12` or `yoursite.com`.)
- `docker compose up -d`

## Stop / Rebuild /Start

- stop: `docker compose down`
- rebuild: `docker compose build`
- start: `docker compose up -d`

## Test the GovStack BB APIs

1. `curl -k https://localhost/processes`
2. `curl -k https://localhost/processes/14`
3. `curl -k -X POST https://localhost/processes/14/start`
4. `curl -k https://localhost/instances`
5. `curl -k https://localhost/instances/12`
