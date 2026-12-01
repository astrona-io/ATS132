# The lab's own checks. check.py runs this file with wants(), git(),
# exists(), read() and resolve() defined.

HISTORY = '742df42200ba7b435d8654edc38e1b895ec3827b'


def answer(name):
    """The text of one answer file in the workspace, without surrounding space."""
    path = WORKSPACE + '/' + name
    assert exists(path), 'Missing ' + path
    return read(path).strip()


def history_unchanged():
    require_repository()
    assert resolve('main') == HISTORY, 'The history of main has changed; the answers must describe the starting history'


def normalized(text):
    """Lines with their spaces and tabs squeezed, for output with column padding."""
    return [' '.join(line.split()) for line in text.strip().splitlines()]


if wants('added-commit'):
    history_unchanged()
    added = git('log', '--format=%H', '--', 'beacon.md').split()[-1]
    given = answer('added.txt')
    assert given and resolve(given) == added, 'added.txt does not name the commit that added beacon.md'

if wants('file-history'):
    history_unchanged()
    assert answer('beacon-history.txt') == git('log', '--oneline', '--', 'beacon.md'), \
        'beacon-history.txt does not match the one-line log of beacon.md'

if wants('author-counts'):
    history_unchanged()
    assert normalized(answer('authors.txt')) == normalized(git('shortlog', '-sn', 'main')), \
        'authors.txt does not hold the commit count of each author on main, busiest first'
