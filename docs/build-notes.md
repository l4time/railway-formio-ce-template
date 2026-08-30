# Form.io CE Build Notes

Status: Published and in monitoring. These notes preserve the package rationale and proof evidence used before publication.

## Current Candidate State

- Decision state: `Published / Maintaining`.
- Score: 76 after the 2026-07-01 live Railway proof.
- Package source: `templates/formio-ce/`.
- Package docs: `templates/formio-ce/docs/`.
- Business thesis: exact Railway Form.io CE coverage is missing, while adjacent form products are crowded.
- Main risk: support confusion around CE vs Enterprise, OSL-3.0 obligations, generated secrets, backup/restore, default form permissions, and optional features users may assume are included.

## Implemented Package

- `Dockerfile` pins `formio/formio:4.7.1`.
- Observed upstream base-image digest recorded: `sha256:542f74fc7556cf1ea5a1874874a5cf19715f3d5d6c4e9da7b2770b23321acc95`.
- `start.sh` builds `NODE_CONFIG` at runtime from Railway variables and generated secrets.
- `railway.json` sets health check path `/form`, timeout `300`, and restart policy `ON_FAILURE`.
- Source README documents services, variables, wrapper behavior, first run, persistence, backups, updates, OSL-3.0, exclusions, and troubleshooting.

## Wrapper Rationale

The package uses a wrapper instead of requiring users/template editors to hand-write `NODE_CONFIG` JSON. This is safer because:

- Railway reference variables and generated secrets can stay as ordinary environment variables.
- JSON quoting errors are avoided.
- Missing required settings fail fast before the app starts half-configured.
- Secret values are not printed by the wrapper.
- Public URL settings can be derived from `RAILWAY_PUBLIC_DOMAIN` while still allowing `FORMIO_PUBLIC_URL` override.

## Runtime Variables

Required:

- runtime-required `ROOT_EMAIL`, supplied by the public template as the
  non-secret default `admin@example.com`
- generated `ROOT_PASSWORD`
- `MONGO_URL` from Railway native MongoDB private reference
- generated `JWT_SECRET`
- generated `MONGO_SECRET`

Optional compatibility/override:

- `FORMIO_MONGO_URL`
- `DATABASE_URL`
- `FORMIO_PUBLIC_URL`
- `FORMIO_PUBLIC_HOST`
- `FORMIO_PROTOCOL`
- `FORMIO_JWT_SECRET`
- `FORMIO_MONGO_SECRET`

## Proof Evidence Incorporated

- Railway ran the pinned image successfully.
- App listened on Railway-injected `PORT=8080` during clean package proof; package docs now treat Railway `PORT` as the source of truth.
- Public `/` and `/form` returned `200`.
- `/health` returned `400 Invalid alias`; package health is `/form`.
- Admin login worked at `/admin/login`.
- Synthetic form creation, authenticated submission, and readback passed.
- Anonymous submission returned `401`; docs now explain default permissions.
- Restart/redeploy preserved admin login, forms, and submissions through MongoDB.
- MongoDB remained private after proof TCP proxy removal; the base template must not publish native MongoDB with a public TCP proxy.
- Bounded logs did not expose generated root/JWT/Mongo secret values.

## Known V1 Limitation / Exception

MongoDB backup/restore with preserved application secrets is documented but
has not been proved across every Railway plan or backup mechanism. The
published v1 therefore carries an explicit recovery-evidence limitation; the
clean deploy, restart/redeploy persistence, and public consumer smoke do not
constitute restore proof.

This is not a retroactive blocker for the unchanged published `4.7.1`
runtime. A disposable backup/restore proof is required before any future image
version, migration, or material runtime/persistence change advances.

## Stop Conditions Still Relevant

- Clean package deploy fails from zero.
- Template-generated variables do not persist across redeploys.
- `RAILWAY_PUBLIC_DOMAIN` is unavailable or insufficient and requires a mandatory manual URL variable not represented in the template.
- A future runtime/version/persistence change is proposed without a proved
  disposable MongoDB backup/restore using preserved app secrets.
- Docs or listing copy imply uploads/S3, SMTP, PDFs, OAuth/SAML, Developer Portal/projects, reporting, premium components, Enterprise support, or legal advice.

## Next Gate

Recommended next subagent: Support Analyst at the 7-day or 30-day checkpoint, or sooner if marketplace health, deploy-success, revenue, support, or upstream release signals appear.

Support Analyst scope:

- Read `operations/dashboard.md`, `operations/candidates.md`, `templates/formio-ce/`, and the public Railway template/search state.
- Check deploy count, active deploys, health/deploy success, support issues, upstream release freshness, README gaps, and promote/improve/retire recommendation.
- Do not create Railway resources.

Deploy Tester scope after QA fixes:

- Clean deploy from `templates/formio-ce/`.
- Use one public app service and one private Railway native MongoDB with no public TCP proxy.
- Verify generated `ROOT_PASSWORD`, `JWT_SECRET`, and `MONGO_SECRET` persist.
- Verify `/form`, `/admin/login`, form creation, authenticated submission/readback, anonymous `401`, restart/redeploy persistence, and no secret leakage in bounded logs.
- Verify whether `FORMIO_PUBLIC_URL` is optional or required.
- Do not publish.
