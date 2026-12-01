# The lab's own checks. check.py runs this file with wants(), git(),
# exists(), read() and resolve() defined.

MAIN = 'f2a1ad9a3c0b6f538212856ee00a497a4f7ef681'
CALIBRATE = '225bd4b8f6170ad11e6bb6a04ba8f50005ccc20b'


def answer(name):
    """The text of one answer file in the workspace, without surrounding space."""
    path = WORKSPACE + '/' + name
    assert exists(path), 'Missing ' + path
    return read(path).strip()


def history_unchanged():
    require_repository()
    assert resolve('main') == MAIN and resolve('calibrate') == CALIBRATE, \
        'The history has changed; the answers must describe the starting history'


if wants('two-ago'):
    history_unchanged()
    assert answer('two-ago.txt') == git('show', 'main~2'), \
        'two-ago.txt does not hold git show for the commit two before the newest commit on main'

if wants('release-hash'):
    history_unchanged()
    assert answer('release.txt') == resolve('v1.0'), \
        'release.txt does not hold the full hash of the commit tagged v1.0'

if wants('branch-file'):
    history_unchanged()
    assert answer('calibration.txt') == git('show', 'calibrate:calibration.md'), \
        'calibration.txt does not match calibration.md on the branch calibrate'
