"""Check game metadata, imports and inventory docs."""
import json
import re
from pathlib import Path

root = Path(__file__).resolve().parent.parent
data = root / '.lake/gamedata'
game = json.loads((data / 'game.json').read_text())
expected = {'UniformMotion': 9, 'Acceleration': 8, 'Thermodynamics': 8, 'MomentumEnergy': 8}
assert game['worldSize'] == expected, game['worldSize']
assert sorted(game['worlds']['edges']) == sorted([['UniformMotion', 'Acceleration'], ['UniformMotion', 'Thermodynamics'], ['Acceleration', 'MomentumEnergy']]), game['worlds']['edges']
imports = []
names = set()
for world, count in expected.items():
    aggregator = (root / f'Game/Levels/{world}.lean').read_text()
    modules = re.findall(rf'^import (Game\.Levels\.{world}\.\w+)$', aggregator, re.M)
    assert len(modules) == len(set(modules)) == count, modules
    imports.extend(modules)
    boss_source = (root / (modules[-1].replace('.', '/') + '.lean')).read_text()
    assert 'Title "Boss:' in boss_source, world
    assert not re.search(r'^New(?:Tactic|Theorem|Definition) ', boss_source, re.M), world
    for number, module in enumerate(modules, 1):
        source = (root / (module.replace('.', '/') + '.lean')).read_text()
        assert re.search(rf'^Level {number}$', source, re.M), module
        name = re.search(r'^Statement (\w+)', source, re.M).group(1)
        assert name not in names, name
        names.add(name)
        assert f'TheoremDoc PhysicsGame.{name} ' in source, module
        level = json.loads((data / f'level__{world}__{number}.json').read_text())
        assert level['statementName'] == f'PhysicsGame.{name}', level['statementName']
        assert not re.search(r'\b(sorry|admit)\b', source), module
        for earlier in re.findall(rf'^import (Game\.Levels\.{world}\.\w+)$', source, re.M):
            assert earlier in modules[:number - 1], (module, earlier)

docs = '\n'.join(p.read_text() for p in (root / 'Game/Doc').glob('*.lean'))
for module in imports:
    source = (root / (module.replace('.', '/') + '.lean')).read_text()
    for kind in ('Tactic', 'Theorem', 'Definition'):
        for line in re.findall(rf'^New{kind} (.+)$', source, re.M):
            for item in line.split():
                assert f'{kind}Doc {item} ' in docs or f'{kind}Doc {item}\n' in docs, item
assert (root / '.i18n/config.json').is_file()
support = (root / 'Game/Support/Physlib.lean').read_text()
assert 'import Physlib.Units.WithDim.Speed' in support
assert not re.search(r'^(?:theorem|lemma|Statement) ', support, re.M)
assert 'import Physlib\n' not in support
calculus = (root / 'Game/Support/UniformMotion.lean').read_text()
assert 'public import Physlib.ClassicalMechanics.FreeParticle.Basic' in calculus
assert not re.search(r'^(?:Statement|def|abbrev|structure) ', calculus, re.M)
assert not any(f'PhysicsGame.{name}' in calculus for name in names)
thermal = (root / 'Game/Support/Thermodynamics.lean').read_text()
assert 'public import Physlib.Thermodynamics.Temperature.Basic' in thermal
assert 'public import Physlib.Thermodynamics.IdealGas.Basic' in thermal
assert not re.search(r'^(?:theorem|lemma|Statement|def|abbrev|structure) ', thermal, re.M)
image_sources = [root / 'Game.lean', *root.glob('Game/Levels/**/*.lean')]
for source in image_sources:
    for image in re.findall(r'!\[[^\]]*\]\((images/[^)]+)\)', source.read_text()):
        asset = root / image
        served = data / image
        assert asset.is_file() and served.is_file(), image
        assert asset.read_bytes() == served.read_bytes(), image
print('Physics game valid: 33 named levels in four ordered worlds, documented inventory, narrow Physlib support.')
