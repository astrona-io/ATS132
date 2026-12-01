# Look Past The Last Change

`git blame` names the commit that last changed each line. Usually that is what you want. But sometimes the last change is not the interesting one. Someone fixed a number in a line, and the blame now names them, while the part you care about was written long before. To find the commit that first wrote that part, you look past the last change.

## The last change hides the first

Line 4 of `docking.md`:

```sh
cd ~/orbit
git blame -L 4,4 docking.md
```

```text
cf43fac4 (Nova Reyes 2026-06-07 09:30:00 +0000 4) 2. Match the speed of the station: 0.1 m/s.
```

Nova changed this line on 7 June and added the speed. But the words "Match the speed of the station" are older. Who wrote them?

## Blame the parent

The commit before `cf43fac4` is `cf43fac4~1`. Blame the file as it was there:

```sh
git blame -L 4,4 cf43fac~1 -- docking.md
```

```text
32dd03f2 (Nova Reyes 2026-06-03 11:30:00 +0000 4) 2. Match the speed of the station.
```

In the commit before the change, line 4 was the original line, written by Nova on 3 June in `32dd03f2`, when the file was added. These are the three steps:

1. `git blame -L <n>,<n> <file>` names the commit that last changed the line.
2. If that commit did not write the part you care about, blame its parent: `git blame -L <n>,<n> <commit>~1 -- <file>`.
3. Repeat until the line in the output shows the part you care about for the first time. Check that commit with `git show`.

![Diagram: three versions of line 4 of docking.md over time. Commit 32dd03f writes "2. Match the speed of the station.". Commit cf43fac changes it to "2. Match the speed of the station: 0.1 m/s.". git blame on HEAD names cf43fac; git blame on cf43fac~1 names 32dd03f.](images/look-past.svg)

Line numbers can shift between versions, when someone adds or removes lines above. Before you trust `-L`, run `git blame` on the whole file at the older commit, or `git show <commit>~1:<file>`, and look for the line.

## When the line did not exist yet

If you go back too far, the line is not there:

```sh
git blame -L 6,6 9519be4~1 -- docking.md
```

```text
fatal: file docking.md has only 5 lines
```

Before `9519be4`, `docking.md` had five lines. So `9519be4` is the commit that added line 6, and with it the spelling mistake.

## Check with git grep in an older commit

`git grep` can confirm the result. Search the commit before:

```sh
git grep -n recieve v1.0~1
```

The output is empty: the mistake was not there before `v1.0`. In `v1.0` it is:

```sh
git grep -n recieve v1.0
```

```text
v1.0:docking.md:6:4. Wait until you recieve the green light.
```

So the mistake came in with `v1.0`, commit `9519be4`, by Kai Okafor on 5 June 2026.

## Common pitfalls

> [!WARNING]
> - Write the commit before `--` and the file after it: `git blame <commit>~1 -- <file>`.
> - `~1` goes back one commit. Blaming the same commit again gives the same answer.
> - Line numbers can differ in older versions. Check the line text, not only its number.
