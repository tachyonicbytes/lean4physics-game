"""Check the import ZIP after extraction into a fresh directory."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import tempfile
from zipfile import ZipFile


def main(archive):
    toolchain = subprocess.check_output(['lean', '--print-prefix'], text=True).strip()
    lake = str(Path(toolchain) / 'bin/lake')
    with tempfile.TemporaryDirectory(prefix='physics-import-') as temporary:
        base = Path(temporary)
        game = base / 'game'
        game.mkdir()
        with ZipFile(archive) as release:
            release.extractall(game)
        manifest = json.loads((game / 'lake-manifest.json').read_text())
        # Match the server: a fresh HOME, no inherited Lake cache settings,
        # and a read-only game tree. Use the actual toolchain binary above.
        env = {'HOME': str(base), 'PATH': os.environ['PATH'], 'GIT_TERMINAL_PROMPT': '0'}
        for package in manifest['packages']:
            directory = game / '.lake/packages' / package['name']
            revision = subprocess.check_output(
                ['git', 'rev-parse', 'HEAD'], cwd=directory, env=env, text=True).strip()
            if revision != package['rev']:
                raise ValueError(f"Wrong extracted revision for {package['name']}: {revision}")
        try:
            for directory, folders, files in os.walk(game, topdown=False):
                for name in files:
                    file = Path(directory) / name
                    file.chmod(file.stat().st_mode & ~0o222)
                Path(directory).chmod(Path(directory).stat().st_mode & ~0o222)
            for target in ([], ['GameServer']):
                subprocess.run([lake, 'build', '--no-build', *target], cwd=game, env=env, check=True)
        finally:
            # TemporaryDirectory must be able to remove the extracted tree.
            for directory, folders, files in os.walk(game):
                Path(directory).chmod(Path(directory).stat().st_mode | 0o700)
    print('Extracted archive dependencies and importer freshness checks passed.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('archive', type=Path)
    main(parser.parse_args().archive.resolve())
