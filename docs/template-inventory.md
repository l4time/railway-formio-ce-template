# Form.io CE Template Inventory

Status: published and monitored since 2026-07-01. The Phase-A product-kit
retrofit in this local directory is repository-only and is not claimed shipped
until a later authorized GitHub publication and public read-back.

## Public identity

| Field | Current public value |
|---|---|
| Display name | Form.io CE |
| Template ID | `472b3da2-37fe-41b9-93e8-4a00a366225b` |
| Template code | `formio-ce-on-railway` |
| Deploy route | `https://railway.com/deploy/formio-ce-on-railway` |
| Source repository | `https://github.com/l4time/railway-formio-ce-template` |
| Pre-retrofit public commit | `84bc40ab31c05ebfad60df11d868b70e44f4d5af` |
| Pre-retrofit public tree | `f1ab0c90233b97476ea309eedab9a4cf68acb9ac` |
| Lifecycle | Published / Maintaining; Active monthly monitoring |

## Runtime contract

| Field | Answer |
|---|---|
| Source type | Small wrapper using a pinned upstream base image |
| Upstream version | Form.io CE `4.7.1` |
| Observed upstream base-image digest | `sha256:542f74fc7556cf1ea5a1874874a5cf19715f3d5d6c4e9da7b2770b23321acc95` |
| Start command | `/usr/local/bin/railway-formio-start`, then `node --no-node-snapshot main` |
| Readiness | Terminal Railway deployment `SUCCESS` plus `GET /form` HTTP 200; no boot-duration SLA |
| Public routing | Expose only `formio` on Railway `PORT`, normally `8080` |
| Private networking | Railway-native MongoDB through a private service reference; no public TCP proxy |
| Volumes | None |
| Other services | No Redis, Postgres, Bucket, worker, or cron |
| Generated secrets | `ROOT_PASSWORD`, `JWT_SECRET`, `MONGO_SECRET`, and MongoDB credentials |
| User-supplied secrets | None for the base template |
| Update strategy | Exact pin; backup and disposable restored-copy testing before any change |

## Service map

| Service | Type | Public | Persistence |
|---|---|---:|---|
| `formio` | Wrapper using `formio/formio:4.7.1` | Yes | Stateless; no app volume |
| `MongoDB` | Railway-native MongoDB | No | Managed database storage |

## Variable strategy

The current public template supplies:

- `ROOT_EMAIL=admin@example.com` as a non-secret default that users may change
  before first boot.
- Generated `ROOT_PASSWORD`, `JWT_SECRET`, and `MONGO_SECRET`.
- `MONGO_URL=${{MongoDB.MONGO_URL}}` as a private service reference.
- `PORT=8080`.

The wrapper still requires a non-empty `ROOT_EMAIL` at runtime. It resolves
MongoDB from `FORMIO_MONGO_URL`, `MONGO_URL`, or `DATABASE_URL`; JWT and Mongo
secrets have corresponding `FORMIO_*` aliases. Public URL fields come from
explicit overrides or `RAILWAY_PUBLIC_DOMAIN`. The wrapper builds
`NODE_CONFIG` in memory and does not print secret values.

## Published proof and monitoring

- The 2026-07-01 clean proof and zero-prompt public consumer smoke passed.
- `/form`, admin login, synthetic form creation, authenticated submission,
  readback, and restart/redeploy persistence passed.
- Anonymous submission returned `401` under default permissions.
- MongoDB was private and temporary proof resources were removed.
- Public listing/search and support health remain under dashboard monitoring.

No specific boot-time duration is promised. A consumer should treat the
deployment as ready only after terminal `SUCCESS` and `/form` HTTP 200.

## Repository product kit

- Deploy/boot/service map: `README.md`.
- Variables: `docs/environment-variables.md`.
- Restart, migration, recovery, and rollback: `docs/operations.md`.
- Support and no-secrets intake: `docs/support.md` and issue forms.
- Legal/security/trademark: `SECURITY.md`, `LICENSE`, `NOTICE.md`,
  `TRADEMARKS.md`.
- Change/contribution/conduct/provenance: `CHANGELOG.md`, `CONTRIBUTING.md`,
  `CODE_OF_CONDUCT.md`, `assets/README.md`.

## Open boundaries

- The local Phase-A repository kit needs independent QA, authorized GitHub
  publication, and public commit/path read-back before it can be marked shipped.
- MongoDB backup/restore guidance is documented but is not claimed proved for
  every Railway plan or backup mechanism.
- Screenshots are intentionally absent until a synthetic, redacted asset has
  recorded provenance.
- Form.io CE `4.8.1` is a separate Phase-B retest; this package makes no
  compatibility claim.
- Uploads/S3, SMTP, PDFs, SSO/OAuth, Developer Portal/projects, reporting,
  premium components, and Enterprise support remain outside the base contract.
