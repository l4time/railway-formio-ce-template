# Form.io CE Marketplace Overview

Status: published and monitored. This document records the current public
listing and the repository-only Phase-A copy update; it is not a pending
publication draft.

## Current listing

| Field | Public value |
|---|---|
| Title | Form.io CE |
| Template code | `formio-ce-on-railway` |
| Deploy route | `https://railway.com/deploy/formio-ce-on-railway` |
| Category | Other |
| Runtime | Form.io CE `4.7.1` plus Railway-native MongoDB |

[Deploy Form.io CE](https://railway.com/deploy/formio-ce-on-railway)

The public template provides a pinned upstream base image, private native
MongoDB, generated root/JWT/Mongo secrets, a non-secret
`ROOT_EMAIL=admin@example.com` default, runtime `NODE_CONFIG`, public app
routing, and `/form` health behavior.

No boot-duration SLA is claimed. The readiness contract is terminal Railway
deployment `SUCCESS` followed by `GET /form` returning HTTP 200.

## Positioning

Form.io CE is a self-hosted form builder and forms API backed by MongoDB. The
template removes initial MongoDB, secret, public URL, port, and health-check
wiring while keeping the service map to one public app and one private native
database.

The supported workflow is initial admin login, form creation, authenticated
synthetic submission/readback, and MongoDB-backed persistence. Anonymous
submissions return `401` until permissions are configured.

Do not imply official Form.io support, Enterprise licensing, uploads/S3, SMTP,
PDF/PDF+, SAML/OAuth/custom JWT, Developer Portal/projects, reporting, premium
components, public anonymous submission by default, legal advice, or a
production compliance guarantee.

## Operator guardrails

- Preserve MongoDB, `JWT_SECRET`, and `MONGO_SECRET`.
- Back up MongoDB before migrations or risky changes.
- Keep MongoDB private with no public TCP proxy.
- Use synthetic data for initial validation and public support reports.
- Review OSL-3.0 obligations for the intended use.
- Treat uploads/storage and Enterprise features as separate, unproved work.

## Assets

No screenshot, logo, or demo video is currently distributed from this
repository. A future asset must use synthetic data, remove secrets and private
identifiers, avoid Enterprise-only promises, and record provenance.

## Repository retrofit state

The existing listing is already public. The 2026-08-31 Phase-A work improves
repository documentation, issue intake, security/legal notices, support
routing, and provenance without changing `Dockerfile`, `start.sh`,
`railway.json`, or the `4.7.1` runtime. Do not describe those repository assets
as publicly shipped until an authorized GitHub publication and public read-back
record the resulting commit.
