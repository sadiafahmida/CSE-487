#!/usr/bin/env bash
set -euo pipefail
# Guarded starter: inspect and adapt paths before running.
BASE="${HOME}/root-ca"
echo "This creates a NEW lab Root CA. Do not run on a production machine."
read -r -p "Type CREATE-NEW-LAB-ROOT to continue: " confirm
[[ "$confirm" == "CREATE-NEW-LAB-ROOT" ]] || { echo "Cancelled"; exit 1; }
umask 077
mkdir -p "$BASE"/{certs,crl,newcerts,private}
touch "$BASE/index.txt"
[[ -f "$BASE/serial" ]] || echo 1000 > "$BASE/serial"
cp "$(dirname "$0")/openssl.cnf.example" "$BASE/openssl.cnf"
echo "Review $BASE/openssl.cnf. Update its dir paths to $BASE before issuing."
echo "Generate key and self-signed certificate only after reviewing the config:"
echo "  openssl genpkey -algorithm RSA -aes-256-cbc -pkeyopt rsa_keygen_bits:3072 -out $BASE/private/root-ca.key.pem"
echo "  openssl req -config $BASE/openssl.cnf -key $BASE/private/root-ca.key.pem -new -x509 -days 3650 -sha256 -extensions v3_ca -out $BASE/certs/root-ca.cert.pem"
echo "Keep the key offline and encrypted. Never upload it."
