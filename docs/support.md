# Support Boundary and Triage

## Template owner supports

- The `4.7.1` image pin and wrapper-controlled runtime configuration.
- Railway `PORT`, `/form`, public app routing, and private native MongoDB.
- Required-variable validation and generated-secret documentation.
- Reproducible deploy, persistence, recovery, and documentation defects.
- Repository issue intake, security policy, notices, and provenance.

## Other owners

- Form.io CE features, UI, API behavior, permissions, migrations, and upstream
  vulnerabilities: upstream Form.io.
- Enterprise licensing/modules, PDF/PDF+, SSO, Developer Portal, reporting,
  premium components, and official support: Form.io.
- Railway accounts, billing, domains, MongoDB, builds, networking, and platform
  incidents: Railway support.
- Forms, submissions, access policy, integrations, backups, retention,
  credentials, and unsupported changes: the operator.
- Uploads and object storage: outside this template's proved contract.

## Severity and labels

- `S0 security-data`: credential exposure, auth bypass, or data-integrity risk.
- `S1 deploy`: clean deploy, boot, health, private database, or persistence
  failure.
- `S2 docs-setup`: variable, first-run, backup, restore, or docs defect.
- `S3 enhancement-upstream`: non-urgent improvement or upstream dependency.
- Add `template bug`, `upstream`, or `user config` to clarify ownership.

Vulnerabilities belong in a private advisory. Public issues must use synthetic
data and sanitized evidence. Never post credentials, connection strings, JWTs,
cookies, respondent data, forms/submissions, environment dumps, private
domains, backups, or raw logs.
