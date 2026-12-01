# The lab's own checks. check.py runs this file with wants(), git(),
# exists(), read() and resolve() defined.

MAIN = '1a8b16703cd57b54b8bbf4b9fbeefa2f96800caa'
TYPO = '951aadacbe03440897d88e7a0a0c14dcc76767f1'


def answer(name):
    """The text of one answer file in the workspace, without surrounding space."""
    path = WORKSPACE + '/' + name
    assert exists(path), 'Missing ' + path
    return read(path).strip()


def history_unchanged():
    require_repository()
    assert resolve('main') == MAIN, \
        'The history has changed; the answers must describe the starting history'


if wants('typo-lines'):
    history_unchanged()
    expected = '\n'.join(line.split(':', 1)[1] for line in git('grep', '-n', 'seperate', 'main').splitlines())
    assert answer('typo-lines.txt') == expected, \
        'typo-lines.txt does not hold what git grep -n seperate prints'

if wants('typo-commit'):
    history_unchanged()
    named = answer('typo-commit.txt')
    assert named and ' ' not in named and resolve(named) == TYPO, \
        'typo-commit.txt does not name the commit that first wrote seperate'

if wants('typo-author'):
    history_unchanged()
    lines = [line.strip() for line in answer('typo-author.txt').splitlines()]
    assert lines == ['Kai Okafor', '2026-09-03'], \
        'typo-author.txt does not hold the author and the date of the commit that first wrote seperate'
