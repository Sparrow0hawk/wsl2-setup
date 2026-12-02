#!/usr/bin/env bash

set -e

# Download keychain
curl -LO https://github.com/danielrobbins/keychain/releases/download/3.0.10/keychain-3.0.10.pyz

chmod +x keychain-3.0.10.pyz

# move keychain into your user bin folder (which should be in your PATH)
mv keychain-3.0.10.pyz ~/bin/keychain

# Verify installation
keychain version

# add line to your .bashrc to run keychain on shell startup
echo 'eval "$(keychain add --eval ~/.ssh/id_ed25519)"' >> ~/.bashrc
