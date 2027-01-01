"""Publish only named, synthetic test captures, never arbitrary device photos or failure screenshots."""
import json
from pathlib import Path
import shutil
import subprocess
import tempfile


CAPTURES = {
    'iphone': {'Italian home': 'home', 'Sunset Wave': 'coloring', 'Notebook': 'notebook'},
    'ipad': {'Italian library': 'library', 'Italian lesson': 'paper'},
}


def extract(family, images, staging):
    folder = staging / family
    subprocess.run(['xcrun', 'xcresulttool', 'export', 'attachments', '--path', f'build/{family}.xcresult',
                    '--output-path', str(folder)], check=True)
    tests = json.loads((folder / 'manifest.json').read_text())
    for title, slug in images.items():
        matches = [item['exportedFileName'] for test in tests for item in test['attachments']
                   if not item['isAssociatedWithFailure'] and item['suggestedHumanReadableName'].startswith(title + '_')]
        if len(matches) != 1:
            raise SystemExit(f'Expected one {family} screenshot named {title!r}, found {len(matches)}')
        subprocess.run(['sips', '-s', 'format', 'png', '-Z', '1400', str(folder / matches[0]),
                        '--out', str(staging / f'{family}-{slug}.png')], check=True, stdout=subprocess.DEVNULL)


if __name__ == '__main__':
    dest = Path('docs/screenshots')
    with tempfile.TemporaryDirectory(dir='build') as temp:
        staging = Path(temp)
        for family, images in CAPTURES.items():
            extract(family, images, staging)
        dest.mkdir(parents=True, exist_ok=True)
        for image in staging.glob('*.png'):
            shutil.copyfile(image, dest / image.name)
            print(dest / image.name)
