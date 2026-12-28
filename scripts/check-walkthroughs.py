"""Check walkthrough freshness; regenerate with --write."""
import argparse
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parent.parent
WORLDS = {'UniformMotion': ('UNIFORM_MOTION', 'Uniform Motion of a Free Particle'),
          'Acceleration': ('ACCELERATION', 'Acceleration'),
          'Thermodynamics': ('THERMODYNAMICS', 'Temperature and an Ideal Gas'),
          'MomentumEnergy': ('MOMENTUM_ENERGY', 'Momentum and kinetic energy')}


def strings(source, command):
    pattern = rf'^\s*{command}(?:\s*\([^"\n]*\))?\s*("(?:\\.|[^"\\])*")'
    return [json.loads(match[1], strict=False) for match in re.finditer(pattern, source, re.M)]


def render(root, world, title):
    text = f'# {title} — student walkthrough\n\n'
    text += ('This reading preview is generated from the authored Lean levels. It includes\n'
             'all lesson text, goals, hints and new inventory. Hints appear at their\n'
             'corresponding proof stages in the game. This document is not a proof checker.\n\n')
    if world in ('UniformMotion', 'Acceleration', 'MomentumEnergy'):
        text += '`open ClassicalMechanics` is active, so `FreeParticle` refers to Physlib’s `ClassicalMechanics.FreeParticle`.\n\n'
    if world == 'Thermodynamics':
        text += ('This world branches directly from Uniform motion. The temperature type and\n'
                 'ideal-gas entropy coordinates are separate APIs; quantities use consistent units.\n\n')
    world_source = (root / f'Game/Levels/{world}.lean').read_text()
    parts = re.split(r'^Level (\d+)\s*$', world_source, flags=re.M)
    levels = parts[2::2]
    for number, source in enumerate(levels, 1):
        if int(parts[2 * number - 1]) != number:
            raise ValueError(f'Unexpected level order in {world}: {parts[2 * number - 1]}')
        text += f'## {number}. {strings(source, "Title")[0]}\n\n'
        text += strings(source, 'Introduction')[0].replace('](images/', '](../images/') + '\n\n'
        statement = re.search(r'^Statement\b.*?(?= := by\n)', source, re.M | re.S)[0]
        text += f'```lean\n{statement} := by\n  -- Your proof\n```\n\n'
        hints = re.findall(r'^\s*Hint(\s*\([^"\n]*\))?\s*("(?:\\.|[^"\\])*")', source, re.M)
        visible, hidden = [], []
        for options, message in hints:
            (hidden if 'hidden := true' in options else visible).append(json.loads(message, strict=False))
        text += '**Goal hints (shown at the corresponding proof stage):**\n\n'
        text += '\n'.join('- ' + hint for hint in visible) + '\n\n'
        if hidden:
            text += '<details>\n<summary>Optional fallback hints</summary>\n\n'
            text += '\n'.join('- ' + hint for hint in hidden) + '\n\n</details>\n\n'
        text += '**After completing the level:** ' + strings(source, 'Conclusion')[0] + '\n\n'
        inventory = re.findall(r'^New(?:Tactic|Theorem|Definition) .*$', source, re.M)
        if inventory:
            text += '```lean\n' + '\n'.join(inventory) + '\n```\n\n'
    return text, len(levels)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, default=ROOT)
    parser.add_argument('--write', action='store_true')
    args = parser.parse_args()
    count = 0
    for world, (name, title) in WORLDS.items():
        rendered, size = render(args.root, world, title)
        destination = args.root / f'docs/{name}.md'
        if args.write:
            destination.write_text(rendered)
        elif destination.read_text() != rendered:
            parser.exit(1, f'Stale walkthrough: {destination}. Run python3 scripts/check-walkthroughs.py --write\n')
        count += size
    print(f'Walkthroughs match all {count} authored lessons.')


if __name__ == '__main__':
    main()
