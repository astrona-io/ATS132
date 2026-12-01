---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is one command.

## typo-commit.txt names Lena's commit

`git blame -L 5,5 hatch.md` names `fd34e077`, the last change to the line. That commit changed `3 minutes` to `2 minutes`; the typo was already there. Blame the parent: `git blame -L 5,5 fd34e07~1 -- hatch.md`.

## typo-author.txt has the wrong date format

Line 2 must be the date alone, `2026-09-03`, as `git blame` prints it. `Thu Sep 3` from `git show` is the same date in another format; write it as year, month and day.

## typo-author.txt has the email address

Line 1 is the name only: `Kai Okafor`, without `<kai@starfleet.example>`.

## typo-lines.txt has no line number

Add `-n`: `git grep -n seperate > typo-lines.txt`.

## A check says the history has changed

You fixed the typo and committed, which moved `main`. The answers describe the starting history.
