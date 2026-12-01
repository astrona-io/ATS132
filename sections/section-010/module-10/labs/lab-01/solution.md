# Find The Commit That Added A File — Solution

You solve this lab with `git log` limited to one file and with `git shortlog`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

The terminal starts in another folder. Move into the repository and list the whole history:

```sh
cd ~/beacon-132-010-01-01
git log --oneline
```

```text
742df42 (HEAD -> main) Record the second signal
942be67 Set the beacon interval
d20bf00 Add the watch schedule
e8e26a8 Raise the beacon power
e173c65 Record the first signal
61a3403 Add the beacon settings
0759b4a Start the signal log
```

The hashes are the same in every copy of this lab, because the commits were made with fixed dates. The messages alone do not tell you for sure which commits touched `beacon.md`.

## Step 2: the history of one file (check `file-history`)

Put the path at the end, after `--`, to keep only the commits that changed it:

```sh
git log --oneline -- beacon.md
```

```text
942be67 Set the beacon interval
e8e26a8 Raise the beacon power
61a3403 Add the beacon settings
```

Save the same output to the file. The `>` sign sends the output into a file instead of the screen. In a file, Git leaves out the decorations such as `(HEAD -> main)`:

```sh
git log --oneline -- beacon.md > beacon-history.txt
```

## Step 3: the commit that added the file (check `added-commit`)

The newest commit is at the top, so the commit that added `beacon.md` is the last line: `61a3403`. Check it in the long form:

```sh
git log -n 1 61a3403
```

```text
commit 61a340317eaf920ccbe818cd8fad584add164417
Author: Kai Okafor <kai@starfleet.example>
Date:   Thu Jul 2 09:20:00 2026 +0000

    Add the beacon settings
```

Kai Okafor added the file on 2 July. Save the short hash alone:

```sh
echo 61a3403 > added.txt
```

## Step 4: count the commits per author (check `author-counts`)

`-s` prints only the counts, and `-n` sorts the authors by them:

```sh
git shortlog -sn
```

```text
     3	Nova Reyes
     2	Kai Okafor
     2	Lena Park
```

Save it:

```sh
git shortlog -sn > authors.txt
```

## Step 5: submit

The three files are new and untracked, which is what the lab wants:

```sh
git status --short
```

```text
?? added.txt
?? authors.txt
?? beacon-history.txt
```

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab. To clean up answer files like these in your own projects, delete them with `rm`.

## Common pitfalls

> [!WARNING]
> - `added.txt` holds only the hash, not the whole line with the message.
> - The commit that added the file is the oldest one, at the bottom of the file's log, not the newest.
> - Do not add the files with `git add` and commit them. The checks compare them with the starting history, and a new commit changes it.
