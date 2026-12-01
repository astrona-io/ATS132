# Reading History

Every commit you make adds one entry to the history of your project. After a few weeks, a project has hundreds of entries, and the answers to most questions about it are in there: what changed last week, which commit broke a file, who wrote a line and why. This section teaches you to read that history and to find the commits you need.

The section starts with `git log`, the command that lists commits. You learn its long and short forms, how to draw the history as a graph with every branch, and how to show only the commits of one author or of one file. `git shortlog` then sums up the history by author.

Next, you learn the names Git gives a commit. Every commit has a hash, a long ID that never changes. Branches and tags are short names that point to a commit, and `HEAD` is the commit you are on now. From `HEAD`, you can count backwards with `HEAD~1` and `HEAD^`. `git show` uses any of these names to print what a commit changed.

Last, you learn to look at a file instead of the whole project. `git blame` shows, for each line of a file, the commit that last changed it, with its author and date. `git grep` searches the files of the project for a word, now or in any older commit.

## What you will learn

When you finish this section, you will be able to:

- List the history with `git log`, in the short form `--oneline`, limited to a number of commits with `-n`, and as a graph of all branches with `--graph --all`.
- Show only the commits of one author with `--author` and only the commits that changed one file with `-- <path>`, and sum up the history with `git shortlog`.
- Name a commit by its full or short hash, by a branch or tag name, by `HEAD`, and relative to `HEAD` with `HEAD~1`, `HEAD~2` and `HEAD^`.
- Show what one commit changed with `git show`.
- Find who last changed each line of a file and when with `git blame`, and search the files of the project with `git grep`.
