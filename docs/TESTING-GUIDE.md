# Testing guide

Run tests only against your own isolated lab.

| Test | Expected result | Evidence to retain |
|---|---|---|
| Valid CA chain | Certificate verifies to the lab Root CA | `openssl verify` output |
| Untrusted CA | Validation fails | Client/browser output |
| Hostname mismatch | TLS hostname verification fails | `curl` or browser output |
| Wrong certificate purpose | Verification fails for wrong EKU | `openssl verify -purpose` output |
| Expired certificate | Trusted-but-expired certificate is rejected | Certificate dates and client/server output |
| Revoked certificate | Client certificate is rejected using current CRL | Nginx error log and CRL serial |
| Expiry warning | Monitor warns inside configured threshold | Script output |
| TLS 1.0/1.1 | Handshake refused | `openssl s_client` output |
| Weak cipher | Negotiation refused | `openssl s_client` output |
| Genuine PDF | Signature verifies | pyHanko validation output |
| Modified PDF | Signature validation fails | pyHanko validation output |
| AI impersonation tabletop | Staff workflow blocks sensitive action pending independent verification | Scenario record; not deepfake detector evidence |

Do not mark a test PASS until the actual observed output supports the expected result. A generic HTTP 400 or TLS error alone may not identify the exact cause; correlate with server logs and certificate/CRL details.
