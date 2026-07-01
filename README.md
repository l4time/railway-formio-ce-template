# Form.io CE on Railway

Deploy Form.io Community Edition on Railway with a pinned upstream image, Railway-native MongoDB, generated secrets, and a Railway health check.

This repository is a minimal Railway wrapper around `formio/formio:4.7.1`. It exists so Railway can apply config-as-code and so Form.io receives a safe runtime `NODE_CONFIG` assembled from Railway variables instead of a hand-written JSON secret.

## Runtime

- Form.io image: `formio/formio:4.7.1`
- Observed image digest: `sha256:542f74fc7556cf1ea5a1874874a5cf19715f3d5d6c4e9da7b2770b23321acc95`
- App port: Railway `PORT`, normally injected as `8080`
- Health check: `/form`
- Database: Railway native MongoDB over private networking

## Required Variables

| Variable | Purpose |
|---|---|
| `ROOT_EMAIL` | Initial root/admin account email. |
| `ROOT_PASSWORD` | Generated initial root/admin password. Preserve it for first login. |
| `MONGO_URL` | Railway MongoDB private connection reference. `FORMIO_MONGO_URL` or `DATABASE_URL` also work. |
| `JWT_SECRET` | Generated stable JWT signing secret. |
| `MONGO_SECRET` | Generated stable secret for encrypted Mongo-stored values. |

Optional public URL overrides:

| Variable | Purpose |
|---|---|
| `FORMIO_PUBLIC_URL` | Full external URL if Railway's public domain variable is not enough. |
| `FORMIO_PUBLIC_HOST` | External host override. |
| `FORMIO_PROTOCOL` | Protocol used with `RAILWAY_PUBLIC_DOMAIN`; defaults to `https`. |

## Wrapper Behavior

`start.sh` validates that MongoDB, root credentials, and app secrets are present. It builds `NODE_CONFIG` at runtime with:

- `port` set to Railway's injected `PORT`; the wrapper defaults to `8080` if `PORT` is absent.
- MongoDB URL from `FORMIO_MONGO_URL`, `MONGO_URL`, or `DATABASE_URL`.
- `jwt.secret` from `JWT_SECRET` or `FORMIO_JWT_SECRET`.
- `mongoSecret` from `MONGO_SECRET` or `FORMIO_MONGO_SECRET`.
- Public `domain`, `host`, and `protocol` from `FORMIO_PUBLIC_URL` or Railway's `RAILWAY_PUBLIC_DOMAIN`.
- `allowedOrigins` set to `["*"]`, matching the upstream CE default used in proof.

The wrapper does not print secret values. Do not rotate `JWT_SECRET` or `MONGO_SECRET` after users create data unless you have tested the impact and have backups.

## First Run

1. Deploy the template.
2. Open the public Railway URL for the `formio` service.
3. Sign in at `/admin/login` with `ROOT_EMAIL` and the generated `ROOT_PASSWORD`.
4. Create a test form.
5. Submit one authenticated test response.
6. Read the submission back.

The 2026-07-01 Railway proof showed anonymous submission returns `401` with default permissions. Configure form permissions inside Form.io before expecting public anonymous submissions.

## Persistence

Form.io state lives in Railway MongoDB: users, forms, submissions, roles, and app configuration. The app service has no volume in this v1 package.

Preserve:

- The Railway MongoDB service.
- `JWT_SECRET`.
- `MONGO_SECRET`.
- The image tag used for the deployment.

Deleting MongoDB destroys the instance data. Rotating app secrets can invalidate sessions or encrypted values.

## Backup And Restore

Before upgrades or risky changes:

1. Export or snapshot the Railway MongoDB database.
2. Store the backup outside the running project.
3. Record the Form.io image tag and digest.
4. Preserve `JWT_SECRET`, `MONGO_SECRET`, and the root admin credential securely.
5. Restore into a disposable clone and verify login, forms, submissions, and `/form` health before relying on the backup.

For restore, attach a Railway MongoDB service containing the restored data, reuse the preserved app secrets, deploy the same image tag or a tested compatible replacement, then verify the admin and basic form flows.

## Updates

This package pins `formio/formio:4.7.1`. Do not switch to `latest`, `rc`, or a moving branch.

Before changing the image tag:

- Review upstream release and license notes.
- Back up MongoDB.
- Preserve generated app secrets.
- Test the new tag in a disposable Railway clone.
- Verify `/form`, admin login, form creation, authenticated submission, readback, restart persistence, and bounded logs.

## OSL-3.0 Notice

Form.io Community Edition is licensed under OSL-3.0. Review the upstream license before modifying, distributing, or offering the software as a network service. This template is not legal advice and is not official Form.io support.

## Excluded From V1

This base template does not include uploads/S3, SMTP, PDF/PDF+, SAML/OAuth, custom JWT integrations, Developer Portal/projects, reporting, premium components, Enterprise support, Enterprise licensing, or multi-instance scaling.

## Troubleshooting

Public URL does not load:

- Confirm the app service public domain targets the active `PORT`; Railway normally injects `PORT=8080`.
- Confirm MongoDB is private, has no public TCP proxy, and is reachable through the referenced connection variable.
- Set `FORMIO_PUBLIC_URL` if browser URLs do not match the Railway domain.

Health check fails:

- Use `/form`; do not use `/health`, which returned `400 Invalid alias` during proof.
- Check logs for Mongo connection errors, missing required variables, or port binding issues.

Admin login fails:

- Confirm `ROOT_EMAIL` and generated `ROOT_PASSWORD` were present on first boot.
- Confirm the same MongoDB service is still attached.
- If restoring, reuse the original `JWT_SECRET` and `MONGO_SECRET`.

Forms or submissions disappear after restart:

- Confirm the MongoDB service was not replaced or deleted.
- Confirm `MONGO_URL` still points to the same database.
- Confirm generated app secrets were not rotated.

Expected Enterprise feature is missing:

- Confirm the feature exists in Form.io CE before treating it as a template bug.
- Uploads/S3, SMTP, PDF/PDF+, SAML/OAuth, Developer Portal/projects, reporting, premium components, and Enterprise support are outside this v1 package.
