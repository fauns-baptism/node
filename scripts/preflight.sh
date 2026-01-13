#!/usr/bin/env sh

set -e

ENV_FILE="${NETWORK_ENV:-.env.mainnet}"

echo "Using env file: $ENV_FILE"

if [ ! -f "$ENV_FILE" ]; then
  echo "Error: environment file '$ENV_FILE' not found"
  exit 1
fi

set -a
. "$ENV_FILE"
set +a

REQUIRED_VARS="
OP_NODE_L1_ETH_RPC
OP_NODE_L1_BEACON
OP_NODE_L1_BEACON_ARCHIVER
"

MISSING=0

for VAR in $REQUIRED_VARS; do
  VALUE=$(eval echo \$$VAR)
  if [ -z "$VALUE" ]; then
    echo "Missing required variable: $VAR"
    MISSING=1
  fi
done

if [ "$MISSING" -eq 1 ]; then
  echo "Preflight checks failed"
  exit 1
fi

echo "Preflight checks passed"
