# Changelog

## Public runtime baseline

- Public wrapper commit before this retrofit:
  `84bc40ab31c05ebfad60df11d868b70e44f4d5af`.
- Public wrapper tree before this retrofit:
  `f1ab0c90233b97476ea309eedab9a4cf68acb9ac`.
- Public product-kit payload commit:
  `a2eac5e941117c878f46e374c5268e81f3cc1635`. A following metadata-only
  commit records this read-back; neither commit changes runtime bytes.

## 2026-08-31

- Rename the repository heading to `Form.io CE`.
- Add the direct deploy path and explicit two-service topology.
- Document variables, first boot, restart/migration, recovery, support, and
  no-secrets intake.
- Add issue forms, labels, security, legal, contribution, conduct, and
  no-screenshot provenance assets.
- Preserve `Dockerfile`, `start.sh`, `railway.json`, and Form.io CE `4.7.1`
  byte-for-byte.

## Update policy

Never use a floating image tag. Review release, OSL-3.0, migrations,
vulnerabilities, and immutable image identity. Back up MongoDB and test a
restored disposable copy before changing the pin. Repeat boot, health, auth,
roles, forms, authenticated submission/readback, permissions, restart,
restore, logs, secret redaction, and independent QA.

## Rollback policy

Restore a matching pre-update MongoDB backup into a fresh database and use its
matching image and preserved secrets. Do not point an older image at newer
migrated data unless that exact downgrade has been independently proved.
