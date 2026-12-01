# Name A Commit

To talk about a commit, you need a name for it. "The commit where Kai fixed the airlock" works between people, but Git needs something exact. Git gives every commit a hash, and it lets you use shorter names too: the name of a branch, the name of a tag, `HEAD` for the commit you are on, and names that count back from there.

This module explains each kind of name and when to use it. Then it uses `git show` to print what one commit changed.

## What you will learn

After this module, you can:

- name a commit by its full hash or by a short hash;
- name a commit by a branch or a tag, and explain the difference between the two;
- explain what `HEAD` is;
- count back from a commit with `HEAD~1`, `HEAD~2` and `HEAD^`;
- show what a commit changed with `git show`, list only the changed files with `--stat`, and print a file as it was in an older commit.

## How the module is laid out

**Hashes, Branches, Tags And HEAD** explains the four kinds of names. **Count Back From HEAD** names the commits before a commit with `~` and `^`. **Show A Commit** reads the output of `git show`. A graded lab follows the last part.

## Before you start

You need `git log --oneline` and `git log --oneline --graph --all` from the module Read The Log. A branch is a name for one line of work, such as `main`.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43. Your Git identity is already set. Your home folder holds the repository `orbit` from the first module: six commits on `main`, a tag `v1.0`, and a second branch, `power`, with one more commit.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
