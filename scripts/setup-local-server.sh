#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
engine_dir="$repo_root/vendor/leangame"
engine_tag=v4.36.0

mkdir -p "$repo_root/vendor"
if [[ ! -d "$engine_dir" ]]; then
  git clone --branch "$engine_tag" --depth 1 \
    https://github.com/leanprover-community/lean4game.git "$engine_dir"
fi
if [[ "$(git -C "$engine_dir" describe --tags --exact-match HEAD)" != "$engine_tag" ]]; then
  echo "Expected $engine_dir at $engine_tag. Update that checkout before continuing." >&2
  exit 1
fi

# Local games live beside the engine.
if [[ ! -e "$repo_root/vendor/physics" && ! -L "$repo_root/vendor/physics" ]]; then
  ln -s .. "$repo_root/vendor/physics"
fi
if [[ "$(cd "$repo_root/vendor/physics" && pwd -P)" != "$(cd "$repo_root" && pwd -P)" ]]; then
  echo "Expected vendor/physics to point to this project's game directory." >&2
  exit 1
fi

cd "$engine_dir"
CYPRESS_INSTALL_BINARY=0 npm ci
