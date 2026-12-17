# Security and reproducibility notes

## Secrets policy

The repository must contain only public certificates and sanitized configuration examples. Never commit private keys, passphrases, passwords, access tokens, VM images, live SQLite databases or real patient information.

## Fresh installation principle

A reproducer must create a new CA hierarchy and fresh certificates. The repository is not a distribution channel for the original lab's CA identity. This ensures that a cloned repository does not inherit trust in the original team's private keys.

## What must be exported from the original VMs before claiming exact reproduction

- Complete Flask source tree and static/templates assets from `/opt/dhrubotara_portal` (exclude `.venv`, databases with real data, signing keys and secrets).
- Sanitized Nginx configuration and service unit/Gunicorn launch configuration.
- Sanitized OpenSSL CA config, certificate profile extensions and scripts from Root/Issuing CA VMs.
- AI scripts and synthetic dataset.
- pyHanko signing/verification commands or scripts, with no private signing material.
- Exact package versions (`pip freeze` after reviewing for local/private packages).
- Sanitized test evidence and architecture diagrams.

## Reproducibility levels

- Documentation-only: someone can understand the architecture.
- Script-assisted: someone can recreate the CA/server/client using the documented steps and templates.
- Full reproducibility: all application source, sanitized configuration, dependencies and test instructions are present and have been tested on a clean machine.

Do not describe the repository as fully reproducible until a clean install by another user has been completed.
