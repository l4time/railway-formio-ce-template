# Security Policy

Privately report package defects involving credential or form/submission
exposure, authentication bypass, public MongoDB access, unsafe secret handling,
incorrect runtime configuration, destructive persistence, or misleading
recovery guidance.

Use a [GitHub private security advisory](https://github.com/l4time/railway-formio-ce-template/security/advisories/new).
If advisories are unavailable, request a private channel through the repository
owner's GitHub profile. Never open a public issue for a vulnerability.

Include the wrapper version, Form.io CE `4.7.1` pin and upstream base-image
digest prefix, impact, safe synthetic reproduction, and sanitized evidence. Never include passwords,
MongoDB URLs, JWT or Mongo secrets, cookies, respondent data, form schemas,
submissions, backups, private domains, Railway tokens, environment dumps, or
raw logs.

Upstream vulnerabilities belong to the
[Form.io security process](https://github.com/formio/formio/security).
Railway platform vulnerabilities belong to Railway.

## Tested boundary

- Only the app is public; Railway-native MongoDB remains private.
- Root password, JWT secret, and Mongo secret are generated and kept stable.
- The wrapper fails fast when required values are absent and does not print
  their values.
- State lives in MongoDB; the app has no volume.
- The supported image is pinned to `formio/formio:4.7.1`.

Uploads/storage, custom authentication, Enterprise services, and operator
customizations are outside this tested boundary.
