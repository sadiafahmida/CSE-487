# Branch Client

Install the lab Root CA public certificate into the OS/browser trust store. Install the branch client certificate and its private key securely from a local protected source; never download a private key from GitHub. Configure `portal.dhrubotara.test` to resolve to the Lab Server. Confirm the certificate has `clientAuth` EKU and is not expired or revoked.