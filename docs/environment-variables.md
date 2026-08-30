# Environment Variables

## Required values

| Variable | Source | Secret | Stability rule |
|---|---|---:|---|
| `ROOT_EMAIL` | Public template default `admin@example.com`; user-overridable | No | Runtime-required; change before first boot if a different initial administrator identity is wanted |
| `ROOT_PASSWORD` | Railway-generated | Yes | Preserve securely; never place it in issues |
| `MONGO_URL` | Railway MongoDB service reference | Yes | Keep attached to the same private database |
| `JWT_SECRET` | Railway-generated | Yes | Keep stable for the life of the instance |
| `MONGO_SECRET` | Railway-generated | Yes | Keep stable for the life of the instance |

`FORMIO_MONGO_URL` takes precedence over `MONGO_URL`; `DATABASE_URL` is the
last compatibility fallback. `FORMIO_JWT_SECRET` and `FORMIO_MONGO_SECRET` are
aliases used only when their primary variables are absent.

The current published template is zero-prompt for `ROOT_EMAIL`: it supplies the
non-secret `admin@example.com` default. The wrapper still treats the variable
as runtime-required and fails if it is removed or empty.

## Optional and platform values

| Variable | Source | Secret | Behavior |
|---|---|---:|---|
| `FORMIO_PUBLIC_URL` | User input | No | Overrides the complete external URL |
| `FORMIO_PUBLIC_HOST` | User input | No | Overrides the external host |
| `FORMIO_PROTOCOL` | User input | No | Defaults to `https` |
| `RAILWAY_PUBLIC_DOMAIN` | Railway | No | Supplies the default public host and URL |
| `PORT` | Railway | No | Listener port; wrapper fallback is `8080` |

The wrapper builds `NODE_CONFIG` in memory and does not print secret values. It
sets MongoDB, port, JWT secret, Mongo secret, public URL fields, and
`allowedOrigins: ["*"]`, matching the tested CE baseline.

## Rotation and redaction

Do not rotate `JWT_SECRET` or `MONGO_SECRET` as routine maintenance. Rotation
may invalidate sessions or encrypted values. Treat rotation as a tested
recovery exercise with a current MongoDB backup.

Never paste credentials, MongoDB URLs, JWTs, cookies, environment dumps,
private domains, form/submission data, or raw logs into an issue. Use
`<redacted>` and only synthetic evidence.
