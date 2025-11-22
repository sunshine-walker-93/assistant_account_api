#!/usr/bin/env bash
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}" )/.." && pwd)"
cd "$ROOT_DIR"
PROTO_FILES=$(find proto -name '*.proto' -print)
if [[ -z "$PROTO_FILES" ]]; then
  echo "No proto files found"
  exit 0
fi
protoc \
  -I proto \
  --go_out=. --go_opt=module=github.com/sunshine-walker-93/assistant_account_api \
  --go-grpc_out=. --go-grpc_opt=module=github.com/sunshine-walker-93/assistant_account_api \
  $PROTO_FILES
