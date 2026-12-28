"""Package a canonical Linux build for hosting."""
import argparse
import importlib.util
import json
import os
from pathlib import Path
import sys
from zipfile import ZIP_DEFLATED, ZipFile

spec = importlib.util.spec_from_file_location('release_check', Path(__file__).with_name('check-release.py'))
checks = importlib.util.module_from_spec(spec)
spec.loader.exec_module(checks)


def add_directory(archive, root, base):
    paths = []
    for directory, folders, files in os.walk(base):
        folders[:] = sorted(f for f in folders if f != '__pycache__')
        # Git requires directories such as .git/refs even when they are empty.
        archive.write(directory, Path(directory).relative_to(root).as_posix() + '/')
        for name in folders + files:
            checks.require(not (Path(directory) / name).is_symlink(),
                           f'Package contains a symlink: {Path(directory) / name}')
        paths.extend(Path(directory) / f for f in sorted(files) if f != '.DS_Store')
    return paths


def package(root, destination):
    checks.require(sys.platform == 'linux', 'Hosting archives must be built on Linux; use the GitHub workflow')
    checks.require((root / 'LICENSE').is_file(), 'Choose and add LICENSE before creating a public release')
    checks.check_manifest(json.loads((root / 'lake-manifest.json').read_text()))
    entries = ['Game', 'Game.lean', 'lakefile.lean', 'lake-manifest.json', 'lean-toolchain',
               'README.md', 'LICENSE', 'Makefile', 'scripts', 'docs', '.lake', '.i18n']
    if (root / 'images').is_dir():
        entries.append('images')
    if (root / 'AUTHORS.md').exists():
        entries.append('AUTHORS.md')
    destination.parent.mkdir(parents=True, exist_ok=True)
    temporary = destination.with_suffix('.partial.zip')
    try:
        with ZipFile(temporary, 'w', compression=ZIP_DEFLATED, compresslevel=6, allowZip64=True) as archive:
            for entry in entries:
                base = root / entry
                checks.require(base.exists(), f'Missing package input: {entry}')
                paths = []
                if base.is_dir():
                    paths = add_directory(archive, root, base)
                else:
                    paths = [base]
                for file in paths:
                    checks.require(not file.is_symlink(), f'Package contains a symlink: {file}')
                    name = file.relative_to(root).as_posix()
                    if name == '.lake/packages/Physlib/lakefile.toml':
                        # The server mounts the game read-only and has an empty Lake cache.
                        config = file.read_text()
                        checks.require(config.count('enableArtifactCache = true') == 1,
                                       'Unexpected Physlib artifact-cache configuration')
                        archive.writestr(name, config.replace('enableArtifactCache = true',
                                                              'enableArtifactCache = false'))
                    else:
                        archive.write(file, name)
        checks.validate(temporary)
        temporary.replace(destination)
    finally:
        temporary.unlink(missing_ok=True)
    print(f'Created {destination}')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, default=Path(__file__).resolve().parent.parent)
    parser.add_argument('--output', type=Path, default=Path('dist/game.zip'))
    args = parser.parse_args()
    try:
        package(args.root.resolve(), args.output.resolve())
    except (ValueError, FileNotFoundError) as error:
        parser.exit(1, f'Cannot package release: {error}\n')
