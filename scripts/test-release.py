"""Test release checks with synthetic archives."""
import contextlib
import importlib.util
import io
import json
import os
from pathlib import Path
import tempfile
import unittest
from zipfile import ZipFile

spec = importlib.util.spec_from_file_location('release_check', Path(__file__).with_name('check-release.py'))
checks = importlib.util.module_from_spec(spec)
spec.loader.exec_module(checks)
trim_spec = importlib.util.spec_from_file_location('trim_indices', Path(__file__).with_name('trim-editor-indices.py'))
trim_indices = importlib.util.module_from_spec(trim_spec)
trim_spec.loader.exec_module(trim_indices)


def fixture():
    files = {name: b'fixture' for name in (
        'lakefile.lean', 'Game.lean', 'LICENSE', '.i18n/config.json',
        '.lake/gamedata/inventory.json', '.lake/build/lib/lean/Game.olean',
        '.lake/packages/GameServer/.lake/build/lib/lean/GameServer.olean',
        '.lake/packages/Physlib/LICENSE', '.lake/packages/mathlib/LICENSE',
        '.lake/packages/GameServer/LICENSE')}
    files['lean-toolchain'] = b'leanprover/lean4:v4.36.0\n'
    files['lake-manifest.json'] = json.dumps({'packages': [
        {'name': 'Physlib', 'type': 'git', 'rev': checks.PIN},
        {'name': 'GameServer', 'type': 'git', 'inputRev': 'v4.36.0'},
        {'name': 'mathlib', 'type': 'git', 'inputRev': 'v4.36.0'}]}).encode()
    files['.lake/gamedata/game.json'] = json.dumps({'worldSize': checks.WORLDS}).encode()
    files['.lake/build/lib/lean/Game.ilean'] = b''
    for world, count in checks.WORLDS.items():
        for number in range(1, count + 1):
            module = f'Game.Levels.{world}.L{number:02}'
            files[f'.lake/gamedata/level__{world}__{number}.json'] = json.dumps({'module': module}).encode()
            files[module.replace('.', '/') + '.lean'] = b'fixture source'
            files['.lake/build/lib/lean/' + module.replace('.', '/') + '.olean'] = b'fixture object'
    return files


class ReleaseChecks(unittest.TestCase):
    def run_archive(self, files):
        with tempfile.TemporaryDirectory() as directory:
            archive = Path(directory) / 'game.zip'
            with ZipFile(archive, 'w') as stream:
                for name, value in files.items():
                    stream.writestr(name, value)
            with contextlib.redirect_stdout(io.StringIO()):
                checks.validate(archive)

    def test_trim_preserves_shared_readonly_cache(self):
        with tempfile.TemporaryDirectory() as directory:
            base = Path(directory)
            cache = base / 'cached-index'
            cache.write_bytes(b'original shared cache')
            game = base / 'game'
            game.mkdir()
            index = game / 'Example.ilean'
            os.link(cache, index)
            os.chmod(cache, 0o444)
            with contextlib.redirect_stdout(io.StringIO()):
                trim_indices.trim(game)
            self.assertEqual(cache.read_bytes(), b'original shared cache')
            self.assertEqual(index.read_bytes(), b'')
            self.assertFalse(index.samefile(cache))

    def test_complete_layout(self):
        self.run_archive(fixture())

    def test_missing_published_diagram(self):
        files = fixture()
        files['Game/Levels/UniformMotion/L01.lean'] = b'Introduction "![Track](images/track.svg)"'
        files['images/track.svg'] = b'<svg/>'
        with self.assertRaisesRegex(ValueError, 'Missing or empty .lake/gamedata/images/track.svg'):
            self.run_archive(files)
        files['.lake/gamedata/images/track.svg'] = files['images/track.svg']
        self.run_archive(files)

    def test_missing_license(self):
        files = fixture()
        del files['LICENSE']
        with self.assertRaisesRegex(ValueError, 'Missing or empty LICENSE'):
            self.run_archive(files)

    def test_missing_runtime(self):
        files = fixture()
        del files['.lake/packages/GameServer/.lake/build/lib/lean/GameServer.olean']
        with self.assertRaisesRegex(ValueError, 'Missing or empty'):
            self.run_archive(files)

    def test_path_manifest(self):
        files = fixture()
        files['lake-manifest.json'] = b'{"packages":[{"name":"Physlib","type":"path","dir":"/tmp/offline"}]}'
        with self.assertRaisesRegex(ValueError, 'temporary path manifests'):
            self.run_archive(files)

    def test_wrong_pin(self):
        files = fixture()
        manifest = json.loads(files['lake-manifest.json'])
        manifest['packages'][0]['rev'] = 'wrong'
        files['lake-manifest.json'] = json.dumps(manifest).encode()
        with self.assertRaisesRegex(ValueError, 'Wrong Physlib'):
            self.run_archive(files)

    def test_missing_level_source(self):
        files = fixture()
        del files['Game/Levels/Thermodynamics/L08.lean']
        with self.assertRaisesRegex(ValueError, 'Missing or empty'):
            self.run_archive(files)

    def test_untrimmed_editor_index(self):
        files = fixture()
        files['.lake/build/lib/lean/Game.ilean'] = b'untrimmed'
        with self.assertRaisesRegex(ValueError, 'empty .ilean'):
            self.run_archive(files)

    def test_unsafe_or_local_paths(self):
        for name in ('../escape', '/absolute', 'vendor/engine/file', '.git/config'):
            with self.subTest(name=name):
                files = fixture()
                files[name] = b'local'
                with self.assertRaises(ValueError):
                    self.run_archive(files)


if __name__ == '__main__':
    unittest.main()
