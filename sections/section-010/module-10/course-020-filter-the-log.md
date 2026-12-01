# Filter The Log

A full log answers "what happened?", but most questions are narrower. What did Kai change? When did `crew.md` change? Who added the docking procedure? You could scroll through the whole log and look, but Git can filter it for you. This page keeps only the commits of one author, then only the commits that changed one file, and then finds the commit that added a file.

## The commits of one author

`--author` keeps only the commits whose author matches a pattern. A pattern is a piece of text to look for; any part of the name or the email address is enough:

```sh
cd ~/orbit
git log --oneline --author=Kai
```

```text
9519be4 (tag: v1.0) Explain the airlock check
420a54b Add the crew list
```

The pattern is case-sensitive, and Git looks in the name and the email address. `--author=kai` still finds Kai, because the email address starts with `kai`, but `--author=okafor` finds nothing. Filters combine with the other options. Lena has made one commit on `main` and one on `power`, so you need `--all` to see both:

```sh
git log --oneline --author=Lena --all
```

```text
02386a8 (power) Add the power budget
83e6701 Add Lena to the crew
```

And with `-n`, you see only the newest matches, here Nova's two newest commits:

```sh
git log --oneline -n 2 --author=Nova
```

```text
cf43fac (HEAD -> main) Set the docking speed
32dd03f Add the docking procedure
```

## The commits that changed one file

To see the history of one file, put its path at the end, after two dashes:

```sh
git log --oneline -- crew.md
```

```text
83e6701 Add Lena to the crew
420a54b Add the crew list
```

Only the two commits that changed `crew.md` are left. The `--` tells Git that everything after it is a path, not a branch or a tag. It is optional when the file exists: `git log --oneline crew.md` prints the same. When the file does not exist, Git cannot tell what you mean and stops:

```sh
git log --oneline nofile.md
```

```text
fatal: ambiguous argument 'nofile.md': unknown revision or path not in the working tree.
Use '--' to separate paths from revisions, like this:
'git <command> [<revision>...] -- [<file>...]'
```

With `--`, the same command prints nothing and no error, because no commit changed that path. Get used to writing `--`; it always works.

Path filters combine with the other options too. Nova's commits that changed `docking.md`:

```sh
git log --oneline --author=Nova -- docking.md
```

```text
cf43fac (HEAD -> main) Set the docking speed
32dd03f Add the docking procedure
```

## The commit that added a file

The log of one file lists every commit that changed it, newest first. The first commit that ever touched the file is the one that added it, so it is always the last line:

```sh
git log --oneline -- docking.md
```

```text
cf43fac (HEAD -> main) Set the docking speed
9519be4 (tag: v1.0) Explain the airlock check
32dd03f Add the docking procedure
```

`32dd03f` added `docking.md`. Look at it in the long form to see who added it and when:

```sh
git log -n 1 32dd03f
```

```text
commit 32dd03f281b9be0b071608a8fdaa96f0971c0cd8
Author: Nova Reyes <nova@starfleet.example>
Date:   Wed Jun 3 11:30:00 2026 +0000

    Add the docking procedure
```

A hash before the path starts the log at that commit, and `-n 1` keeps only that one.

A file that exists only on another branch has no history on yours. `power.md` was added on `power`, so this prints nothing:

```sh
git log --oneline -- power.md
```

Add `--all` to search every branch:

```sh
git log --oneline --all -- power.md
```

```text
02386a8 (power) Add the power budget
```

## Common pitfalls

> [!WARNING]
> - `--author` matches case-sensitively. `--author=okafor` misses `Kai Okafor`.
> - An empty result is not an error. Check the spelling of the path and whether the commit is on another branch (`--all`).
> - Put the path last, after `--`. Everything after `--` is read as a path, so options there are not used as options.
