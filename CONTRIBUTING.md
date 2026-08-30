# Contributing

Use the structured issue forms first. Keep reports reproducible with synthetic
forms and submissions and remove every credential, private URL, identifier,
database value, respondent record, environment dump, backup, and raw log.

Pull requests should explain the affected boundary, exact `4.7.1` image
identity tested, clean-deploy and recovery checks, and any CE/Enterprise,
upload/storage, security, or license impact.

Runtime changes require a separate approved proof and must not silently change
the pin, topology, secrets, health path, or persistence contract. Documentation
changes must pass link, YAML, secret-pattern, and Markdown checks. Original
contributions may be distributed under the MIT wrapper license; upstream
Form.io code remains under its own license.
