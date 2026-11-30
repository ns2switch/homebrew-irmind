"""Use Homebrew's fix for the unavailable macOS Git credential helper on Linux."""

import re
import subprocess


# https://github.com/Homebrew/brew/pull/24656
FIRST_FIXED = (7, 0, 15)


def version():
    result = subprocess.check_output(
        ['brew', '--version'], text=True, timeout=30,
    )
    first = result.partition('\n')[0]
    match = re.fullmatch(r'Homebrew (\d+)\.(\d+)\.(\d+)', first)
    if not match:
        raise ValueError('Expected a stable Homebrew version')
    return tuple(int(number) for number in match.groups())


def ensure_fixed_version():
    initial = version()
    if initial >= FIRST_FIXED:
        return initial
    subprocess.run(['brew', 'update', '--quiet'], check=True, timeout=240)
    updated = version()
    if updated < FIRST_FIXED:
        raise ValueError('Homebrew update did not reach the fixed Linux version')
    return updated


if __name__ == '__main__':
    selected = '.'.join(map(str, ensure_fixed_version()))
    print(f'Linux Homebrew {selected} includes the upstream keychain fix.')
