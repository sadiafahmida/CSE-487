# AI demonstrations

Copy the actual standalone scripts from the original Lab Server into this folder:
- `ai_security_analyzer.py`
- `evaluate_pki_ai.py`
- `certificate_ai_detector.py`

The evaluation previously used 1,000 synthetic records (800 normal, 200 attack-labelled) and reported 94.80% accuracy, 80.33% precision, 98.00% recall and 88.29% F1 on a 250-record test split. These are synthetic-dataset results, not real-world performance. The certificate-profile demonstration used a deliberately unusual self-signed RSA-1024 CA certificate and SHAP explanations. SHAP explains model score, not trust or malicious intent.

The actual script files and dataset were not available in the packaging context. Add them from the original Lab Server before claiming this folder is a complete copy of the AI implementation.
