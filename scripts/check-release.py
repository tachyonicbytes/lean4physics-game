"""Validate a hosting ZIP without extraction."""
import argparse
import json
import re
from pathlib import Path, PurePosixPath
import stat
from zipfile import ZipFile

WORLDS = {'UniformMotion': 9, 'Acceleration': 8, 'Thermodynamics': 8, 'MomentumEnergy': 8}
PIN = 'd0fd66544a9d230412656f15c2f90395c37bba67'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def check_manifest(manifest):
    packages = manifest.get('packages', [])
    require(packages and all(p.get('type') == 'git' for p in packages),
            'Release requires Lake-generated Git dependencies; temporary path manifests cannot be published')
    indexed = {p['name']: p for p in packages}
    require(indexed.get('Physlib', {}).get('rev') == PIN, 'Wrong Physlib revision')
    require(indexed.get('GameServer', {}).get('inputRev') == 'v4.36.0', 'Wrong GameServer release')
    require(indexed.get('mathlib', {}).get('inputRev') == 'v4.36.0', 'Wrong Mathlib release')


def validate(archive):
    with ZipFile(archive) as release:
        names = release.namelist()
        require(len(names) == len(set(names)), 'Duplicate ZIP entries')
        for entry in release.infolist():
            parts = PurePosixPath(entry.filename).parts
            require(parts and not entry.filename.startswith('/') and '..' not in parts
                    and '\\' not in entry.filename, f'Unsafe path: {entry.filename}')
            require(parts[0] not in {'vendor', '.git', 'node_modules', '__pycache__'},
                    f'Local development content in archive: {entry.filename}')
            require(not stat.S_ISLNK(entry.external_attr >> 16), f'Symlink in archive: {entry.filename}')
        files = {item.filename: item for item in release.infolist() if not item.is_dir()}

        def needed(name):
            require(name in files and files[name].file_size > 0, f'Missing or empty {name}')

        for name in ('lean-toolchain', 'lakefile.lean', 'lake-manifest.json', 'Game.lean',
                     'LICENSE', '.i18n/config.json', '.lake/gamedata/game.json',
                     '.lake/gamedata/inventory.json', '.lake/build/lib/lean/Game.olean',
                     '.lake/packages/GameServer/.lake/build/lib/lean/GameServer.olean',
                     '.lake/packages/Physlib/LICENSE', '.lake/packages/mathlib/LICENSE',
                     '.lake/packages/GameServer/LICENSE'):
            needed(name)
        require(release.read('lean-toolchain').decode().strip() == 'leanprover/lean4:v4.36.0',
                'Wrong Lean toolchain')
        manifest = json.loads(release.read('lake-manifest.json'))
        check_manifest(manifest)
        for package in manifest['packages']:
            git = f".lake/packages/{package['name']}/.git"
            for name in ('HEAD', 'config'):
                needed(f'{git}/{name}')
            for directory in ('refs', 'objects'):
                require(f'{git}/{directory}/' in names, f'Missing Git directory: {git}/{directory}/')
        physlib_config = '.lake/packages/Physlib/lakefile.toml'
        needed(physlib_config)
        require(re.search(rb'^enableArtifactCache\s*=\s*false\s*$', release.read(physlib_config), re.M),
                'Physlib artifact cache must be disabled for the read-only server')
        metadata = json.loads(release.read('.lake/gamedata/game.json'))
        require(metadata['worldSize'] == WORLDS, 'Unexpected world/level counts')
        for world, count in WORLDS.items():
            for level in range(1, count + 1):
                name = f'.lake/gamedata/level__{world}__{level}.json'
                needed(name)
                data = json.loads(release.read(name))
                module = data['module'].replace('.', '/')
                needed(f'{module}.lean')
                for image in re.findall(r'!\[[^\]]*\]\((images/[^)]+)\)', release.read(f'{module}.lean').decode()):
                    needed(image)
                    needed(f'.lake/gamedata/{image}')
                    require(release.read(image) == release.read(f'.lake/gamedata/{image}'),
                            f'Stale published diagram: {image}')
                needed(f'.lake/build/lib/lean/{module}.olean')
        indices = [info for name, info in files.items() if name.endswith('.ilean')]
        require(indices and all(item.file_size == 0 for item in indices),
                'Release must contain empty .ilean placeholders')
        require(release.testzip() is None, 'Corrupt ZIP payload')
    print('Import ZIP valid: 33 levels, compiled game/runtime, pinned Git manifest and empty editor indices.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('archive', type=Path)
    args = parser.parse_args()
    try:
        validate(args.archive)
    except (ValueError, KeyError) as error:
        parser.exit(1, f'Release validation failed: {error}\n')
