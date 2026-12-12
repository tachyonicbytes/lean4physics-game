SHELL := /bin/bash

.PHONY: update cache build check setup-preview serve smoke package cache-physlib check-physlib-cache

update:
	lake update -R --keep-toolchain

cache:
	lake exe cache get
	bash scripts/cache-physlib.sh

build: check-physlib-cache
	lake build

check:
	lake build --no-build
	lake build --no-build GameServer
	python3 scripts/check-game.py
	python3 scripts/check-walkthroughs.py

setup-preview:
	bash scripts/setup-local-server.sh

serve:
	bash scripts/serve.sh

smoke:
	node scripts/check-math.mjs
	cd vendor/leangame && NODE_ENV=development node --import tsx ../../scripts/smoke-server.mjs

package: check
	if [ -L .lake/packages/batteries/docs/README.md ]; then rm .lake/packages/batteries/docs/README.md; fi
	python3 scripts/package-game.py

cache-physlib:
	bash scripts/cache-physlib.sh

check-physlib-cache:
	bash scripts/cache-physlib.sh --check
