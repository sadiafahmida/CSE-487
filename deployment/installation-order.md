# Installation order

1. Create isolated VirtualBox network and four VMs.
2. Build Root CA; issue Issuing CA certificate; power Root CA off.
3. Configure Issuing CA database, profiles, issuance and CRL.
4. Generate portal, branch-client and document-signing keypairs/CSRs locally.
5. Issue and install the relevant certificates.
6. Install Flask/Gunicorn application and dependencies on Lab Server.
7. Configure Nginx HTTPS, mTLS and CRL; test configuration before reload.
8. Configure Branch Client trust store, client certificate and portal hostname.
9. Run expiry, revocation, TLS and PDF tests.
10. Run AI demonstrations and record synthetic-data limitations.
