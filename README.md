<!-- foundation:identity -->
# probe-944397

A one-page guestbook where visitors type a short message and see the wall of all messages, newest first.

- Site: https://probe-944397.api.holode.xyz
- Support: support@probe-944397.api.holode.xyz
<!-- /foundation:identity -->

## What this is

A one-page guestbook where visitors type a short message and see the wall of all messages, newest first.

## Who it is for

- visitor

## Main features

- **Post a message** — Visitor types a short message (name + body) and submits it; it appears at the top of the wall.
- **Read the wall** — Visitor sees all messages, newest first, on the single page.

## Core entities

- Message

## Run locally

```bash
bundle install
bin/rails db:prepare
bin/dev
```

Requires Ruby, PostgreSQL, and the usual Rails toolchain. See `bin/setup` if present.

## Demo

A few starter messages so the wall looks alive on first load.

## Deploy notes

Production `config.hosts` is derived from `domain` in `config/foundation.yml`. Keep that value aligned with the real host or every request will 403.
