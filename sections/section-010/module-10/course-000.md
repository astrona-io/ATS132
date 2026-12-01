# Read The Log

A Git repository remembers every commit ever made to it. That memory is only useful if you can read it. `git log` is the command that reads it: it lists the commits, newest first, with who made each one, when, and why.

This module shows `git log` in its long and its short form, how to limit the list, how to draw the history of all branches as a graph, and how to keep only the commits of one person or of one file. It ends with `git shortlog`, which sums up the history by author.

## What you will learn

After this module, you can:

- read the long output of `git log` and print one line per commit with `--oneline`;
- show only the newest commits with `-n` and draw every branch with `--graph --all`;
- show only one author's commits with `--author` and only the commits that changed one file with `-- <path>`;
- find the commit that added a file;
- count the commits of each author with `git shortlog -sn`.

## How the module is laid out

**The Log And Its Short Form** reads the long output, then makes it shorter and draws it as a graph. **Filter The Log** keeps only the commits of one author or of one file, and finds the commit that added a file. **Sum Up The History With Shortlog** groups the commits by author. A graded lab follows the last part.

## Before you start

You need the commands from the earlier courses: `cd`, `git status`, `git add` and `git commit`. A commit is one saved snapshot of the project, with an author, a date and a message. A branch is a name for one line of work, such as `main`.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43. Your Git identity is already set. Your home folder holds the repository `orbit`, the log of a made-up research station. It has six commits on the branch `main` by Nova Reyes, Kai Okafor and Lena Park, a tag `v1.0`, and a second branch, `power`, with one more commit.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
