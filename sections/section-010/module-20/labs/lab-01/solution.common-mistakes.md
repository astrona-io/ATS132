---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is one command.

## two-ago.txt shows the wrong commit

`HEAD~1` is one commit back, `HEAD~2` two. `HEAD~2` on `main` is `59a08c2 Add the relay schedule`. Run `git show HEAD~2 > two-ago.txt` again.

## two-ago.txt was made on the wrong branch

`HEAD` is the commit you are on. If you switched to `calibrate`, `HEAD~2` names another commit. Switch back with `git switch main`, or name the branch: `git show main~2 > two-ago.txt`.

## release.txt holds the short hash or the tag

The check wants the 40 characters that `git log -n 1 v1.0` prints after `commit`, and nothing else on the line. Copy the hash, not `(tag: v1.0)`.

## calibration.txt holds a diff

`git show calibrate` prints the commit. `git show calibrate:calibration.md` prints the file. There is no space around the colon.

## A check says the history has changed

The answers describe the starting history. A commit on `main` or `calibrate` moves the branch. Leave the answer files untracked.
