# Troubleshooting

- **Portal hostname does not resolve:** add `portal.dhrubotara.test` to the lab DNS or the client `/etc/hosts`, pointing to the Lab Server IP.
- **Browser reports unknown issuer:** install the lab Root CA public certificate into the client trust store; verify the certificate chain.
- **mTLS upload fails:** check that the client certificate is valid, has `clientAuth` EKU, chains to the trusted Root CA, and is not revoked; inspect Nginx error logs.
- **Revocation does not take effect:** confirm the CRL is current, contains the certificate serial, is installed at the configured path, and Nginx has reloaded the updated CRL.
- **Nginx fails to start:** run `sudo nginx -t`; check certificate/key paths and file permissions.
- **Gunicorn is unavailable:** check the systemd service status and application logs; confirm the virtual environment and requirements.
- **PDF signature appears untrusted:** verify that the verifier trusts the lab Root CA and that the signing certificate is valid and intended for document signing.
- **SHAP/ML package install fails:** use a compatible Python version and install from `ai/requirements.txt`; record exact versions used.
