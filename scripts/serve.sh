#!/usr/bin/env bash
set -euo pipefail
repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
engine_dir="$repo_root/vendor/leangame"
if [[ ! -d "$engine_dir/node_modules" ]]; then
  echo "Run make setup-preview first." >&2
  exit 1
fi
make -C "$repo_root" build
# Reserve ports 3000/8000 for quantum.
export CLIENT_PORT="${CLIENT_PORT:-3001}"
export PORT="${PORT:-8001}"
echo "Starting http://localhost:$CLIENT_PORT/g/local/physics"
cd "$engine_dir"
exec npm start
