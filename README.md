# Form.io CE

Deploy Form.io Community Edition with a pinned upstream image, Railway-native
MongoDB, generated secrets, and a `/form` health check.

[Deploy Form.io CE](https://railway.com/deploy/formio-ce-on-railway)

This repository is an unofficial, minimal Railway wrapper around
`formio/formio:4.7.1`. It assembles `NODE_CONFIG` at startup from environment
variables so MongoDB credentials and application secrets are not committed as
JSON.

## What Deploys

| Service | Role | Public | Persistence |
|---|---|---:|---|
| `formio` | Form.io CE app on Railway `PORT` | Yes | Stateless; no app volume |
| `MongoDB` | Railway-native MongoDB for users, forms, submissions, roles, and configuration | No | Managed database storage |

No Redis, worker, Bucket, app volume, or Enterprise service is included. Keep
MongoDB private; the base contract does not require a public TCP proxy.

## Expected First Boot

1. Use the direct deploy link. The public template supplies
   `ROOT_EMAIL=admin@example.com`; change that non-secret value before deploy
   if you want a different initial administrator identity.
2. Wait for the app deployment to reach terminal `SUCCESS`.
3. Confirm `GET /form` returns HTTP 200.
4. Open `/admin/login` and sign in with `ROOT_EMAIL` and the generated
   `ROOT_PASSWORD`.
5. Create a synthetic form, submit one authenticated synthetic response, and
   read it back.

No boot-duration SLA is claimed. Readiness means the Railway deployment reaches
terminal `SUCCESS` and `GET /form` returns HTTP 200. Boot fails fast if
MongoDB, root credentials, or app secrets are missing.
Anonymous submissions return `401` under default permissions; configure form
permissions in Form.io before allowing anonymous submissions.

## Runtime Pin

- Image: `formio/formio:4.7.1`
- Observed upstream base-image digest:
  `sha256:542f74fc7556cf1ea5a1874874a5cf19715f3d5d6c4e9da7b2770b23321acc95`
- Port: Railway `PORT`, with wrapper fallback `8080`
- Health: `/form`

This package does not claim compatibility with Form.io CE `4.8.1`.

## Environment Variables

| Variable | Classification | Purpose |
|---|---|---|
| `ROOT_EMAIL` | Runtime-required, public-template default, non-secret | Initial administrator identity; defaults to `admin@example.com` and may be changed before first boot |
| `ROOT_PASSWORD` | Required, Railway-generated secret | Initial administrator password |
| `MONGO_URL` | Required, Railway service-reference secret | Private MongoDB connection; `FORMIO_MONGO_URL` or `DATABASE_URL` may be used instead |
| `JWT_SECRET` | Required, Railway-generated secret | JWT signing secret; `FORMIO_JWT_SECRET` is an alias |
| `MONGO_SECRET` | Required, Railway-generated secret | Encrypts Mongo-stored values; `FORMIO_MONGO_SECRET` is an alias |
| `FORMIO_PUBLIC_URL` | Optional, user-provided non-secret | Full external URL override |
| `FORMIO_PUBLIC_HOST` | Optional, user-provided non-secret | External host override |
| `FORMIO_PROTOCOL` | Optional, user-provided non-secret | Protocol; default `https` |
| `PORT` | Platform-provided, non-secret | HTTP listener port |
| `RAILWAY_PUBLIC_DOMAIN` | Platform-provided, non-secret | Default public hostname |

See [environment variables](docs/environment-variables.md) for precedence,
rotation rules, and redaction guidance.

## Restart, Redeploy, and Migration Boundary

A same-version restart or redeploy should preserve state when the same MongoDB,
`JWT_SECRET`, and `MONGO_SECRET` remain attached. Verify `/form`, admin login,
and a synthetic form/submission after each change.

An image-version change is a migration, not a routine restart. Before changing
the `4.7.1` pin, stop writes, back up MongoDB, preserve matching secrets and
image identity, and validate the candidate against a disposable restored copy.
Do not point an older image at data changed by a newer image unless that exact
downgrade has been proved. See [operations](docs/operations.md).

## Backup and Restore

Back up MongoDB before upgrades or risky changes. Store the backup outside the
live project and preserve the matching image pin, `JWT_SECRET`, `MONGO_SECRET`,
and root credential securely. Restore into a disposable clone first, then
verify login, forms, roles, authenticated submission/readback, and `/form`.

Deleting or replacing MongoDB destroys instance data. Rotating `JWT_SECRET` or
`MONGO_SECRET` may invalidate sessions or encrypted values.

## Support and Security

Use the structured issue forms for reproducible template defects. Read
[support](docs/support.md) first. Never post credentials, MongoDB URLs, JWTs,
cookies, respondent data, forms, submissions, environment dumps, private
domains, backups, or unredacted logs. Report suspected vulnerabilities
privately according to [SECURITY.md](SECURITY.md).

Template support covers the wrapper, Railway wiring, private native MongoDB,
generated-secret setup, `/form` behavior, and documentation. Form.io product
defects belong upstream; Railway account and platform incidents belong to
Railway support.

## Community Edition Boundary

This package covers only the core CE admin, form, authenticated submission, and
MongoDB persistence path. It does not include or promise uploads/S3, SMTP,
PDF/PDF+, SAML/OAuth, custom JWT integrations, Developer Portal/projects,
reporting, premium components, Enterprise licensing or support, multi-instance
scaling, or production compliance review.

Form.io CE is distributed upstream under OSL-3.0. Review [NOTICE.md](NOTICE.md)
and the upstream license before modifying, distributing, or offering it over a
network. The MIT license here applies only to original wrapper/docs material.

## Documentation

- [Environment variables](docs/environment-variables.md)
- [Operations](docs/operations.md)
- [Support](docs/support.md)
- [Template inventory](docs/template-inventory.md)
- [Security policy](SECURITY.md)
- [Notices and trademarks](NOTICE.md)
