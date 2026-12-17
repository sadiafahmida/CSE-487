# Dhrubotara Diagnostics — PKI & Secure Communication

> Educational reproducibility package for the CSE487 PKI mini-project. This repository contains **sanitized templates, deployment guidance and helper scripts**. It does not contain the original VM disks, CA private keys, passwords, or any real patient data.

## What this project demonstrates

- Two-tier PKI: offline Root CA and online Issuing CA.
- Nginx HTTPS portal at `portal.dhrubotara.test`.
- TLS 1.2/1.3 policy and mutual TLS for the branch upload endpoint.
- Certificate issuance, renewal, CRL-based revocation and expiry warnings.
- Flask/Gunicorn application integration (application source must be added from the original Lab Server).
- PDF signing/verification with pyHanko (signing key/certificate must be generated locally).
- Standalone Isolation Forest and SHAP demonstrations using synthetic data.
- Post-quantum readiness experiment notes (X25519MLKEM768 support depends on the OpenSSL build).

## Important reproducibility note

The original implementation was configured across four VirtualBox VMs. The complete live application source, exact VM configuration and sanitized Nginx/OpenSSL files were not present in the files supplied for this packaging step. Therefore this pack is a **reproduction scaffold, not a one-click clone of the original running lab**. Add the original Flask application and validated VM-specific configuration to the marked folders before publishing a claim that the repository fully reproduces the original implementation.

## Lab topology

| Machine | Role | Example address |
|---|---|---|
| Windows host | Runs VirtualBox; owns shared folder | Host-only / NAT configuration is user-defined |
| `DT-Root-CA` | Offline Root CA | Keep powered off except for CA signing operations |
| `DT-Issuing-CA` | Online Issuing CA | Assign a static lab address |
| `DT-Lab-Server` | Nginx, Flask/Gunicorn, SQLite, PDF signing, AI scripts | `10.10.10.5` |
| `DT-Branch-Client` | Browser and branch client certificate | `10.10.10.6` |

Shared folder name used in the original lab: `PKI-Transfer`; Linux mount point: `/media/sf_PKI-Transfer`. Transfer public certificates, CSRs, CRLs and scripts only. Never transfer private CA keys through this shared folder.

## Requirements

- 64-bit host with hardware virtualization; 4 CPU cores minimum, 8 GB RAM minimum (16 GB recommended), and adequate free disk space.
- Oracle VirtualBox.
- Ubuntu Server/Desktop VMs.
- OpenSSL, Python 3, Nginx, Git.
- Python packages listed in `server/requirements.txt` and `ai/requirements.txt`.
- pyHanko and SHAP/Scikit-learn for their respective demonstrations.

## Quick start

1. Clone this repository.
2. Read [`docs/SETUP-GUIDE.md`](docs/SETUP-GUIDE.md).
3. Create the four VMs and configure the isolated lab network.
4. Generate a **new** Root CA and Issuing CA on your own machines using the scripts/templates in `ca/`.
5. Issue new server/client/document-signing certificates. Do not reuse the original project's private keys.
6. Add the Flask application source to `server/app/` and review `server/nginx/portal.conf.example`.
7. Configure the local hostname `portal.dhrubotara.test` on the client and server.
8. Run the checks in [`docs/TESTING-GUIDE.md`](docs/TESTING-GUIDE.md).

The scripts are intentionally conservative and require you to review the OpenSSL configuration and paths before execution. They are not a substitute for a production CA ceremony.

## Repository layout

```text
ca/                 Root and Issuing CA configuration templates and setup scripts
server/             Flask application placeholder, Nginx template and helper scripts
client/             Branch-client setup notes
ai/                 AI evaluation and certificate-profile demo entry points
tests/              Safe local validation scripts
deployment/         VM/network/shared-folder notes
docs/               Setup, testing, security and troubleshooting guides
sample-data/        Synthetic-only demo files
evidence/           Sanitized screenshots and test outputs (add your own)
```

## Security rules

- Never commit `*.key`, private-key PEM/P12/PFX files, passphrases, `.env`, real database files, VM disks or real patient data.
- Generate fresh keys and certificates locally.
- If a secret was ever committed, deleting it in a later commit is insufficient: revoke/replace it and remove it from Git history before publishing.
- Use only synthetic data and systems you own or are authorized to test.
- This is an educational lab, not a production medical-record system.

## Current implementation boundaries

- The original application source and exact original VM configuration must be exported from the Lab Server and added to this repository.
- The two-person approval wrapper is a workflow control; direct OpenSSL CA access may bypass it unless OS permissions enforce separation.
- The issuance-log monitor and AI scripts were standalone, not automatic OpenSSL issuance hooks or live portal integrations.
- AI metrics were measured on a synthetic dataset and must not be presented as real-world performance.
- The certificate-profile anomaly demo used a controlled unusual test certificate; SHAP explains model output, not certificate trust or malicious intent.
- TC-06, TC-09 and TC-10 were not conclusively evidenced in the project record; TC-01/TC-02 required final evidence recapture and TC-07 was provisional.

## License

Choose a license only after confirming all team members agree. See `LICENSE` (MIT template) and update copyright/author information.
