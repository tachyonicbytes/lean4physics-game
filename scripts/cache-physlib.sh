#!/usr/bin/env bash
# Physlib cache only; never compile sources.
set -euo pipefail
repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"
case "${1:-}" in
  '') check_only=false ;;
  --check) check_only=true ;;
  *) echo "Usage: bash scripts/cache-physlib.sh [--check]" >&2; exit 2 ;;
esac

modules=(
  Physlib.ClassicalMechanics.FreeParticle.Basic
  Physlib.Thermodynamics.Temperature.Basic
  Physlib.Thermodynamics.IdealGas.Basic
)

# Check freshness without compilation.
if lake build --no-build "${modules[@]}"; then
  echo "All Physlib modules used by the game are cached and up to date."
  exit 0
fi
if "$check_only"; then
  echo "Physlib cache is incomplete. Run make cache; Physlib will not be compiled automatically." >&2
  exit 1
fi

physics_revision="$(python3 - <<'PY'
import json
from pathlib import Path
manifest = json.loads(Path('lake-manifest.json').read_text())
package = next(p for p in manifest['packages'] if p['name'] == 'Physlib')
if package.get('type') != 'git':
    raise SystemExit('Expected the canonical Git manifest; run make update first')
print(package['rev'])
PY
)"
physics_toolchain="$(tr -d '[:space:]' < lean-toolchain)"
physics_toolchain="${physics_toolchain//\//-}"
physics_toolchain="${physics_toolchain//:/-}"
physics_config="$repo_root/.lake/packages/Physlib/lake-cache.toml"
if [[ ! -f "$physics_config" ]]; then
  echo "Physlib cache configuration is missing; run make update first." >&2
  exit 1
fi

# Fetch the pinned Physlib scope; skip helpers, Alpha and revision backtracking.
LAKE_CONFIG="$physics_config" lake cache get \
  --package=Physlib \
  --scope="physlib-master/$physics_toolchain/physlib" \
  --rev="$physics_revision"

lake build --no-build "${modules[@]}"
echo "Physlib restored from cache; no Physlib source compilation was allowed."
