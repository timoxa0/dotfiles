#!/usr/bin/env bash

PLUGINS="$(dirname "$0")/plugins"
TPM="$PLUGINS/tpm-redux/"


if [ ! -d "$PLUGINS" ]; then
  git clone https://github.com/RyanMacG/tpm-redux.git "$TPM"
fi

if [ -d /opt/homebrew/bin/ ]; then
  export PATH="$PATH:/opt/homebrew/bin"
fi

exec "$TPM/tpm"
