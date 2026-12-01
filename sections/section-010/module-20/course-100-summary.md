# Summary

Every commit has a hash: 40 characters that Git calculates from the commit's content, its author, its date, its message and its parent. A hash names one commit forever. Any unique start of it, at least four characters long, works too; `--oneline` shows seven.

Branches and tags are short names for commits. A branch, such as `main`, points to the newest commit of a line of work and moves with every new commit. A tag, such as `v1.0`, names one commit and stays there. `git branch` and `git tag` list them. `HEAD` is the commit you are on: it points to a branch, and the branch points to a commit. Many commands, such as `git show` and `git log`, start at `HEAD` when you name nothing.

`~` and `^` count back from any name. `HEAD~1` is the parent of `HEAD`, `HEAD~2` its parent, and so on. On a straight line, `HEAD^` equals `HEAD~1` and `HEAD^^` equals `HEAD~2`; the two differ only at merge commits. Relative names move with `HEAD`, so write down a hash to name a commit for good.

`git show <name>` prints the header of a commit and its diff: lines starting with `-` were removed and lines starting with `+` were added. `--stat` lists only the changed files, and `git show <name>:<path>` prints a whole file as it was in that commit.

Key facts to remember:

- `HEAD` is written in capitals.
- Counting past the first commit fails with `unknown revision`.
- `git show` only reads; it never changes your files or the history.

<!-- astrona:playground:destroy -->
