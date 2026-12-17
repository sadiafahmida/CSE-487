# VM network setup

Use an isolated VirtualBox Host-Only or Internal Network for the lab. Assign stable addresses and keep them consistent across Nginx, DNS/hosts entries and test commands. Example known addresses: Lab Server `10.10.10.5`, Branch Client `10.10.10.6`. Select and document an address for the Issuing CA. Keep the Root CA offline except for controlled signing. Do not expose CA administration services publicly.

The Windows host runs VirtualBox; it is not a fifth VM.
