# Setup guide

## 1. Create the VirtualBox lab

Create four Ubuntu VMs:

- `DT-Root-CA`: offline root CA.
- `DT-Issuing-CA`: issuing CA.
- `DT-Lab-Server`: Nginx + Flask/Gunicorn + SQLite + signing utilities.
- `DT-Branch-Client`: browser and branch client certificate.

Use a host-only or internal network for the lab. The exact adapter choice depends on your host. Ensure the server and branch client can communicate over the isolated lab network. Do not expose the CA management interfaces to the public Internet.

The example server/client addresses are `10.10.10.5` and `10.10.10.6`. Pick an unused subnet and update every config consistently if those addresses conflict with your network.

## 2. Configure the shared folder

On the Windows host, configure a VirtualBox shared folder named `PKI-Transfer`. On Ubuntu guests, install VirtualBox Guest Additions if needed and mount it at `/media/sf_PKI-Transfer`.

Use it for public certificates, CSRs, CRLs and scripts only. Do not place private keys or passphrases there.

## 3. Generate a new Root CA

On `DT-Root-CA`, review `ca/root-ca/openssl.cnf.example`, copy it to a protected local directory and adjust paths. Run `ca/root-ca/setup-root-ca.sh` only after reviewing it. Store the private key encrypted and keep the VM offline after signing the Issuing CA certificate.

## 4. Generate the Issuing CA

On `DT-Issuing-CA`, review `ca/issuing-ca/openssl.cnf.example` and `setup-issuing-ca.sh`. Generate a new key and CSR, have the Root CA sign the Issuing CA certificate, then configure the Issuing CA database and policy. Do not copy private keys between machines.

## 5. Issue end-entity certificates

Create separate certificate profiles for:
- TLS server authentication (`serverAuth`) with SAN `DNS:portal.dhrubotara.test`.
- Branch client authentication (`clientAuth`).
- PDF document signing.

Do not reuse one certificate for all purposes. Ensure the profile, EKU, SAN, validity and key usage match the purpose. The examples are templates; verify the resulting certificates with OpenSSL before installing them.

## 6. Configure the Lab Server

Install Nginx, Python 3, venv and required packages. Export and add the original Flask app to `server/app/`. Review `server/nginx/portal.conf.example`, replace example certificate paths and verify with `nginx -t` before reload.

Configure Gunicorn to bind only to localhost (for example port 5000) and let Nginx proxy to it. Configure the CRL path only after generating and installing the Issuing CA CRL.

## 7. Configure the Branch Client

Install the Root CA public certificate into the client trust store. Install the branch client certificate and its private key securely on the client (not in Git). Configure the portal hostname in DNS or `/etc/hosts`, pointing it to the Lab Server address.

## 8. AI and PDF demonstrations

Install dependencies from `ai/requirements.txt`. Add the original AI scripts and synthetic dataset to `ai/`. Generate a new document-signing certificate locally and use it with pyHanko. Never commit signing keys.

## 9. Validation

Follow `TESTING-GUIDE.md`. Keep screenshots and command output in `evidence/`, after removing private data and secrets.
