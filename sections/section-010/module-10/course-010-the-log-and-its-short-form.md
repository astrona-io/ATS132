# The Log And Its Short Form

Sooner or later, every project raises questions about its past. What did we change yesterday? When did this file appear? Which version did we ship? You could ask your team, but Git already knows. Each commit stores its author, its date and a message that explains it, and `git log` lists them for you.

This page reads the long output of `git log` first, then makes it shorter, and then draws the history of every branch as a graph.

## The long form

Move into the repository and run `git log` with no options:

```sh
cd ~/orbit
git log
```

The output starts like this:

```text
commit cf43fac474f6c1f5c7f1dfbd3899332f1a8d030d (HEAD -> main)
Author: Nova Reyes <nova@starfleet.example>
Date:   Sun Jun 7 09:30:00 2026 +0000

    Set the docking speed

commit 9519be45186ae3139d3107ea97c003dcb6c8ae7c (tag: v1.0)
Author: Kai Okafor <kai@starfleet.example>
Date:   Fri Jun 5 16:45:00 2026 +0000

    Explain the airlock check
```

The list goes on with four more commits; only the first two are shown here. Each commit takes five lines:

- `commit` and a long string of letters and digits: the commit's hash, its unique ID. The next module explains hashes.
- `Author`: the name and email address of the person who made the commit.
- `Date`: when the commit was made, with the time zone at the end (`+0000` is UTC).
- The indented line: the commit message.

The newest commit comes first. The text in brackets is a decoration: a name that points to that commit. `HEAD -> main` means you are on the branch `main` and this is its newest commit. `tag: v1.0` is a tag, a fixed name for one commit, here for a release. The next module explains both.

When the log is longer than your screen, Git shows it in the pager `less`, a program that shows long text one screen at a time. Press Space for the next screen and `q` to leave. Leaving the pager does not change anything in the repository.

## One line per commit

Five lines per commit is a lot when you only want an overview. `--oneline` prints each commit on one line:

```sh
git log --oneline
```

```text
cf43fac (HEAD -> main) Set the docking speed
9519be4 (tag: v1.0) Explain the airlock check
83e6701 Add Lena to the crew
32dd03f Add the docking procedure
420a54b Add the crew list
585aa6c Add the station README
```

Each line shows a short hash, the decorations and the first line of the message. The short hash is the first seven characters of the full one: `cf43fac` is the start of `cf43fac474f6...`. It is long enough to name a commit in a small project.

## Only the newest commits

In a big project, the log has thousands of commits. To see only the newest ones, give a number with `-n`:

```sh
git log --oneline -n 2
```

```text
cf43fac (HEAD -> main) Set the docking speed
9519be4 (tag: v1.0) Explain the airlock check
```

`-2` is a short form of `-n 2`. Both mean "at most two commits".

## Every branch as a graph

So far, the log has shown only the branch you are on. The repository has a second branch, `power`. You can list your branches with `git branch`:

```sh
git branch
```

```text
* main
  power
```

The star marks the branch you are on. `--all` adds the commits of every branch to the log, and `--graph` draws how they connect:

```sh
git log --oneline --graph --all
```

```text
* cf43fac (HEAD -> main) Set the docking speed
| * 02386a8 (power) Add the power budget
|/  
* 9519be4 (tag: v1.0) Explain the airlock check
* 83e6701 Add Lena to the crew
* 32dd03f Add the docking procedure
* 420a54b Add the crew list
* 585aa6c Add the station README
```

Each `*` is a commit. The lines on the left show which commit came before which. Read the graph from the bottom up: the history runs in one line up to `9519be4`. There it splits. `main` got `cf43fac`, and `power` got `02386a8`. Without `--all`, `02386a8` is missing from the log, because it is not part of `main`.

![Diagram: the history of orbit. Five commits in one line up to 9519be4 with the tag v1.0. From there, main continues to cf43fac, where HEAD is, and power continues to 02386a8.](images/log-graph.svg)

The options combine in any order. `git log --oneline --graph --all -n 3` draws only the three newest commits of all branches.

None of these commands change the repository. You can run `git log` as often as you like.

## Common pitfalls

> [!WARNING]
> - The log waits in the pager until you press `q`. It is not frozen.
> - Without `--all`, `git log` shows only the history of the branch you are on. A commit on another branch is not lost; it is just not listed.
> - The newest commit is at the top. To read the story from the start, read from the bottom up.
