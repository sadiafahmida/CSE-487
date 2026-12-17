# Issuing CA

Create a fresh Issuing CA on the Issuing CA VM. Its CSR must be signed by the offline Root CA. Configure OpenSSL CA database, policy, profiles and CRL settings locally. Keep the Issuing CA private key encrypted and never commit it.

The original project used an OpenSSL CA configuration at `~/issuing-ca/openssl.cnf`; export a sanitized version and place it here after reviewing for secrets and local absolute paths.
