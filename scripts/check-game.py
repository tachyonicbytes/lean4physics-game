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
sources = []
names = set()
for world, count in expected.items():
    path = root / f'Game/Levels/{world}.lean'
    source = path.read_text()
    sources.append(source)
    levels = re.split(r'^Level (\d+)\s*$', source, flags=re.M)
    assert len(levels) == 1 + 2 * count, world
    for number in range(1, count + 1):
        assert int(levels[2 * number - 1]) == number, (world, number)
        level_source = levels[2 * number]
        if number == count:
            assert 'Title "Boss:' in level_source, world
            assert not re.search(r'^New(?:Tactic|Theorem|Definition) ', level_source, re.M), world
        match = re.search(r'^Statement (\w+)', level_source, re.M)
        assert match, (world, number)
        name = match.group(1)
        assert name not in names, name
        names.add(name)
        assert f'TheoremDoc PhysicsGame.{name} ' in level_source, (world, number)
        level = json.loads((data / f'level__{world}__{number}.json').read_text())
        assert level['statementName'] == f'PhysicsGame.{name}', level['statementName']
        assert level['module'] == f'Game.Levels.{world}', level['module']
        assert not re.search(r'\b(sorry|admit)\b', level_source), (world, number)

docs = '\n'.join(p.read_text() for p in (root / 'Game/Doc').glob('*.lean'))
for source in sources:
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
