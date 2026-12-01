# Find Who Changed A Line

`git log` and `git show` start from commits. Often you start from the other end: you see a line in a file and want to know where it came from. Who wrote it? When? In which commit, and why? Or you see a word and want to know where else it appears.

This module teaches two commands for that. `git grep` finds text in the files that Git tracks. `git blame` tells you, for each line of a file, the commit that last changed it.

## What you will learn

After this module, you can:

- search the tracked files for a word with `git grep`, with line numbers and without caring about capital letters;
- search a file as it was in an older commit or on another branch;
- read the output of `git blame`: commit, author, date and line number;
- limit `git blame` to some lines with `-L`;
- look past the last change to a line, to find the commit that first wrote it.

## How the module is laid out

**Search The Files With git grep** finds text. **Find Who Changed A Line With git blame** reads the author of each line. **Look Past The Last Change** follows a line back through earlier commits. A graded lab follows the last part.

## Before you start

You need `git log`, `git show` and the names `HEAD~1` and `<commit>~1` from the modules Read The Log and Name A Commit.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43. Your Git identity is already set. Your home folder holds the repository `orbit` from the first two modules. Its file `docking.md` has a spelling mistake that this module tracks down.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
