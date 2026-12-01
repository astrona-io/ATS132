---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is one command.

## added.txt names the newest commit

`git log -- beacon.md` lists the newest commit first. The commit that added the file is the oldest, at the bottom. Overwrite the file with the hash from the last line: `echo 61a3403 > added.txt`.

## added.txt holds a whole line

The check reads the file as the name of a commit. `61a3403 Add the beacon settings` is not a name Git understands; `61a3403` is.

## beacon-history.txt has the long form

`git log -- beacon.md` without `--oneline` prints five lines per commit. Run `git log --oneline -- beacon.md > beacon-history.txt` again; `>` overwrites the old file.

## beacon-history.txt lists every commit

The path filter was missing or misspelled. Without `-- beacon.md`, the log shows all seven commits. With a misspelled path, it shows none and the file is empty.

## authors.txt is empty or the command seems to hang

`git shortlog` reads the repository only when it runs in a terminal or when you name a branch. In a script or a pipeline, write `git shortlog -sn HEAD > authors.txt`. If it waits, press Ctrl+C.

## You committed the answer files

A new commit changes the history of `main`, and every check fails. Undo the commit and keep the files with `git reset --soft HEAD~1`, then unstage them with `git restore --staged added.txt authors.txt beacon-history.txt`. The course on undoing mistakes explains both commands.
