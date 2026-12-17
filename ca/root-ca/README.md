# Offline Root CA

Use this VM only for Root CA operations. Keep it powered off and disconnected from routine networks except during a controlled signing ceremony. Generate a fresh encrypted key locally. Do not commit the key or Root CA database.

Review `openssl.cnf.example` and adapt paths before use. The setup script is a guarded starter, not a complete audited CA deployment.
