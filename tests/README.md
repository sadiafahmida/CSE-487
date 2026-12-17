# Tests

Add the validated test commands and scripts here. Do not mark a test as passing without retaining the actual output. Known project status at packaging time:
- TC-04 PASS (approval wrapper denial; direct OpenSSL bypass remains possible)
- TC-05 PASS (wrong certificate purpose rejected)
- TC-08 PASS (expiry warning for certificate with four days remaining)
- TC-11 PASS (genuine PDF signature valid)
- TC-12 PASS with caveat (modified PDF cryptographically unsound; output also had an untrusted-certificate warning)
- TC-13 tabletop PASS (not automated deepfake detection)
- TC-01/02 evidence recapture needed; TC-06 inconclusive; TC-07 provisional; TC-09/10 pending evidence.
