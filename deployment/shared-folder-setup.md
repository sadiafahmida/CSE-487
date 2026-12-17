# Shared folder

Original shared-folder name: `PKI-Transfer`. Original Linux mount point: `/media/sf_PKI-Transfer`. Configure this in VirtualBox on the Windows host and ensure the guest account has appropriate access.

Transfer only public certificates, CSRs, CRLs and non-secret scripts. Do not put CA private keys, document-signing private keys, client private keys, passphrases or database secrets in the shared folder.
