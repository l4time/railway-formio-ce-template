# Operations Guide

## Routine health

1. Confirm terminal deployment `SUCCESS`.
2. Request `GET /form`; expected health is HTTP 200.
3. Confirm only the app is public and MongoDB has no public TCP proxy.
4. Verify admin login and a synthetic form/submission.
5. Inspect only bounded, sanitized logs.

`/health` is not configured; the `4.7.1` proof returned
`400 Invalid alias` there.

## Restart and same-version redeploy

State should remain when the same MongoDB, `JWT_SECRET`, and `MONGO_SECRET`
remain attached. Verify `/form`, admin login, roles, a form, and authenticated
submission/readback. If state appears absent, stop writes and verify the exact
MongoDB reference before creating or restoring anything.

## Backup

1. Stop writes or make the application quiescent.
2. Export or snapshot the complete MongoDB database.
3. Record `4.7.1` and its observed upstream base-image digest.
4. Preserve `JWT_SECRET`, `MONGO_SECRET`, and the root credential separately.
5. Hash, encrypt, and store the backup outside the live project.
6. Periodically restore into a disposable environment.

## Restore

1. Keep the target app stopped.
2. Restore into a private Railway-native MongoDB service.
3. Attach the app to that exact database and restore matching secrets.
4. Start one app instance on the matching `4.7.1` image.
5. Verify `/form`, admin login, roles, forms, authenticated submissions,
   readback, anonymous rejection, and a second restart.
6. Retain the source backup until recovery is independently accepted.

This guidance does not claim one backup mechanism is proved for every Railway
plan or environment.

## Version updates and migrations

An image change is a migration. Never use `latest`, `rc`, or a moving tag.
Review the exact release, license, migrations, vulnerabilities, and immutable
image identity; make a verified backup; preserve the current image and
secrets; and test a disposable restored copy. Repeat boot, `/form`, auth,
roles, forms, authenticated submission/readback, permissions, restart,
restore, logs, and secret-redaction checks.

This repository supports only `4.7.1` and makes no `4.8.1` compatibility claim.

## Rollback

Restore the matching pre-update MongoDB backup into a fresh database and start
its matching older image with preserved secrets. Do not point an older image at
newer migrated data unless that exact downgrade has been proved.

## Incident checklist

- Boot fails: check variable presence and the exact MongoDB reference; never
  print values.
- `/form` fails: verify deployment, `PORT`, routing, and MongoDB reachability.
- Login fails: confirm the same database and secrets remain attached.
- Data appears absent: stop writes and verify the database reference.
- Exposure or auth bypass: stop public use and follow `SECURITY.md`.
- Missing upload, SSO, PDF, SMTP, or Enterprise behavior: confirm the support
  boundary before treating it as an incident.
