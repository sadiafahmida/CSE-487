#!/usr/bin/env bash
set -euo pipefail
BASE="${HOME}/issuing-ca"
echo "Starter only: configure and review openssl.cnf before using."
umask 077
mkdir -p "$BASE"/{certs,crl,csr,newcerts,private}
touch "$BASE/index.txt"
[[ -f "$BASE/serial" ]] || echo 2000 > "$BASE/serial"
[[ -f "$BASE/crlnumber" ]] || echo 2000 > "$BASE/crlnumber"
cp "$(dirname "$0")/openssl.cnf.example" "$BASE/openssl.cnf"
echo "Review $BASE/openssl.cnf and update dir paths."
echo "Create an encrypted RSA-3072 key and CSR locally; submit only CSR to Root CA."
echo "Do not upload private keys or CA database files."
