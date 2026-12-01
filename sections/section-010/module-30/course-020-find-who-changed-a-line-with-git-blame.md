# Find Who Changed A Line With git blame

`git grep` told you that line 6 of `docking.md` has a spelling mistake. Now you want to know who wrote that line, when, and in which commit. With that commit, you can read its message and diff, and ask the right person. `git blame` answers this for every line of a file at once.

The name sounds harsh, but the command does not judge anyone. It is a map from each line to the commit that last changed it.

## Blame a whole file

Give `git blame` a file:

```sh
cd ~/orbit
git blame docking.md
```

```text
32dd03f2 (Nova Reyes 2026-06-03 11:30:00 +0000 1) # Docking procedure
32dd03f2 (Nova Reyes 2026-06-03 11:30:00 +0000 2) 
32dd03f2 (Nova Reyes 2026-06-03 11:30:00 +0000 3) 1. Call the station on channel 4.
cf43fac4 (Nova Reyes 2026-06-07 09:30:00 +0000 4) 2. Match the speed of the station: 0.1 m/s.
32dd03f2 (Nova Reyes 2026-06-03 11:30:00 +0000 5) 3. Open the outer airlock door.
9519be45 (Kai Okafor 2026-06-05 16:45:00 +0000 6) 4. Wait until you recieve the green light.
```

Each line of the file gets one line of output. Read it from left to right:

![Diagram: one line of git blame output split into its parts: the short hash 9519be45, the author Kai Okafor, the date and time 2026-06-05 16:45:00 +0000, the line number 6 and the line itself.](images/blame-columns.svg)

- `9519be45`: the short hash of the commit that last changed the line. `git blame` shows eight characters.
- `Kai Okafor`: the author of that commit.
- `2026-06-05 16:45:00 +0000`: the date and time of that commit, with its time zone.
- `6`: the line number in the file today.
- After the `)`: the line itself.

So Kai Okafor wrote line 6 on 5 June, in commit `9519be45`. Lines 1, 2, 3 and 5 come from Nova's first version of the file, and line 4 from Nova's later change.

The blame of a longer file opens in the pager. Press `q` to leave.

## Only some lines

`-L` limits the output to a range of lines: `-L <first>,<last>`. Line 6 alone:

```sh
git blame -L 6,6 docking.md
```

```text
9519be45 (Kai Okafor 2026-06-05 16:45:00 +0000 6) 4. Wait until you recieve the green light.
```

`-L 4,6` shows lines 4 to 6. This is where the `-n` of `git grep` helps: it gives you the number to put after `-L`.

## From the blame to the commit

The hash in the blame is a commit name like any other. Read its message and change with `git show`:

```sh
git show 9519be45
```

```text
commit 9519be45186ae3139d3107ea97c003dcb6c8ae7c (tag: v1.0)
Author: Kai Okafor <kai@starfleet.example>
Date:   Fri Jun 5 16:45:00 2026 +0000

    Explain the airlock check

diff --git a/docking.md b/docking.md
index 622bd20..85b028c 100644
--- a/docking.md
+++ b/docking.md
@@ -3,3 +3,4 @@
 1. Call the station on channel 4.
 2. Match the speed of the station.
 3. Open the outer airlock door.
+4. Wait until you recieve the green light.
```

The diff confirms it: this commit added the line with the mistake. It is also the commit tagged `v1.0`, so the mistake is in the release.

## Blame an older version

Put a commit name before the file, with `--` between them, to blame the file as it was in that commit:

```sh
git blame v1.0 -- docking.md
```

```text
32dd03f2 (Nova Reyes 2026-06-03 11:30:00 +0000 1) # Docking procedure
32dd03f2 (Nova Reyes 2026-06-03 11:30:00 +0000 2) 
32dd03f2 (Nova Reyes 2026-06-03 11:30:00 +0000 3) 1. Call the station on channel 4.
32dd03f2 (Nova Reyes 2026-06-03 11:30:00 +0000 4) 2. Match the speed of the station.
32dd03f2 (Nova Reyes 2026-06-03 11:30:00 +0000 5) 3. Open the outer airlock door.
9519be45 (Kai Okafor 2026-06-05 16:45:00 +0000 6) 4. Wait until you recieve the green light.
```

At `v1.0`, line 4 was still Nova's first version, without the speed.

## Two more options

`-e` shows the email address instead of the name, and `-s` leaves out the author and the date:

```sh
git blame -e -L 6,6 docking.md
git blame -s -L 6,6 docking.md
```

```text
9519be45 (<kai@starfleet.example> 2026-06-05 16:45:00 +0000 6) 4. Wait until you recieve the green light.
9519be45 6) 4. Wait until you recieve the green light.
```

A file that does not exist fails:

```sh
git blame nothing.md
```

```text
fatal: no such path 'nothing.md' in HEAD
```

## Common pitfalls

> [!WARNING]
> - The date in the blame is the date of the commit, not the date you are reading it.
> - `git blame` names the commit that last changed a line. If someone changed the line later, for example to fix spacing, the blame shows that later commit. The next page goes further back.
> - `git blame` only reads the history. It does not change anything.
