# Summary

`git grep <text>` searches the files that Git tracks and prints each matching line with its file. `-n` adds line numbers, `-i` ignores capital letters, `-w` matches whole words, `-l` prints only file names and `-c` counts the matches per file. Put a commit or branch name after the text to search the files as they were there: `git grep -n speed v1.0`.

`git blame <file>` prints each line of a file with the commit that last changed it: the short hash, the author, the date of the commit and the line number. `-L <first>,<last>` limits it to some lines, and `git blame <commit> -- <file>` blames an older version. The hash leads to `git show`, which prints the message and the diff of that commit.

The last change to a line is not always the one you want. To find the commit that first wrote a line, blame the parent of the last change, `git blame -L <n>,<n> <commit>~1 -- <file>`, and repeat. Line numbers can shift between versions, so check the text of the line. When the line does not exist in a version, the commit after it added the line.

Key facts to remember:

- `git grep` searches only tracked files.
- `git blame` shows the date of the commit, not of the file on your disk.
- Both commands only read the history.

<!-- astrona:playground:destroy -->
