# Known project facts (sanitized)

- Portal: `portal.dhrubotara.test`
- Lab Server: `10.10.10.5`
- Branch Client: `10.10.10.6`
- Nginx HTTPS: 443; Flask/Gunicorn backend: 5000
- Application root: `/opt/dhrubotara_portal`
- Python venv: `/opt/dhrubotara_portal/.venv`
- Signing directory: `/opt/dhrubotara_portal/signing/`
- Nginx CRL path: `/etc/nginx/ssl/issuing-ca.crl.pem`
- Issuing CA config path: `~/issuing-ca/openssl.cnf`
- Shared folder: `PKI-Transfer`, Linux mount `/media/sf_PKI-Transfer`
- CA keys: encrypted RSA-3072
- Expiry monitor threshold: 30 days; scheduled 08:00 daily
- PDF signing library: pyHanko 0.38.2
- AI log evaluation synthetic dataset: 1,000 records; reported 94.80% accuracy, 80.33% precision, 98.00% recall, 88.29% F1
- AI scripts and issuance-log monitor are standalone, not live-portal integrations
