# Show A Commit

The log tells you that a commit exists and why it was made. To see what it changed, you need `git show`. It prints one commit: the same header as `git log`, followed by the exact lines that changed. This page reads that output, makes it shorter with `--stat`, and prints a whole file as it was in an older commit.

## The header and the diff

`git show` with no name shows `HEAD`:

```sh
cd ~/orbit
git show
```

```text
commit cf43fac474f6c1f5c7f1dfbd3899332f1a8d030d (HEAD -> main)
Author: Nova Reyes <nova@starfleet.example>
Date:   Sun Jun 7 09:30:00 2026 +0000

    Set the docking speed

diff --git a/docking.md b/docking.md
index 85b028c..c807864 100644
--- a/docking.md
+++ b/docking.md
@@ -1,6 +1,6 @@
 # Docking procedure
 
 1. Call the station on channel 4.
-2. Match the speed of the station.
+2. Match the speed of the station: 0.1 m/s.
 3. Open the outer airlock door.
 4. Wait until you recieve the green light.
```

The first five lines are the header you know from `git log`. The rest is a diff: the difference between the commit and its parent.

- `diff --git a/docking.md b/docking.md`: the file that changed. `a/` is the old version, `b/` the new one.
- `index 85b028c..c807864 100644`: internal IDs of the two versions of the file. You can skip this line.
- `--- a/docking.md` and `+++ b/docking.md`: lines from the old version are marked `-`, lines from the new one `+`.
- `@@ -1,6 +1,6 @@`: where the change is. The old version shows 6 lines from line 1, and so does the new one.
- A line starting with `-` was removed, a line starting with `+` was added, and a line starting with a space did not change. Git shows a few unchanged lines around each change for context.

So this commit changed one line: line 2 got the speed `0.1 m/s`. Git has no idea of a changed line; it shows the old line removed and the new line added.

## Show any commit

Give `git show` any name from the last two pages. Two commits back:

```sh
git show HEAD~2
```

```text
commit 83e6701f36ef15c0e519ddd8a53f5255d107d7ee
Author: Lena Park <lena@starfleet.example>
Date:   Thu Jun 4 14:00:00 2026 +0000

    Add Lena to the crew

diff --git a/crew.md b/crew.md
index 0c0393c..919eccc 100644
--- a/crew.md
+++ b/crew.md
@@ -2,3 +2,4 @@
 
 - Nova Reyes, commander
 - Kai Okafor, engineer
+- Lena Park, doctor
```

One line was added to `crew.md`. `git show v1.0`, `git show power` and `git show 32dd03f` work the same way. A long output opens in the pager; press `q` to leave.

## Only the changed files

When a commit changes many files, the full diff is long. `--stat` replaces it with one line per file:

```sh
git show --stat HEAD~2
```

```text
commit 83e6701f36ef15c0e519ddd8a53f5255d107d7ee
Author: Lena Park <lena@starfleet.example>
Date:   Thu Jun 4 14:00:00 2026 +0000

    Add Lena to the crew

 crew.md | 1 +
 1 file changed, 1 insertion(+)
```

Each `+` stands for an added line and each `-` for a removed one. Add `--oneline` for the shortest form:

```sh
git show --oneline --stat HEAD~2
```

```text
83e6701 Add Lena to the crew
 crew.md | 1 +
 1 file changed, 1 insertion(+)
```

## A file as it was in a commit

Sometimes you want the whole file as it was, not the change. Write the commit, a colon and the path:

```sh
git show HEAD~3:crew.md
```

```text
# Crew

- Nova Reyes, commander
- Kai Okafor, engineer
```

Three commits ago, Lena was not on the crew list yet. This only prints the old version; your file on disk does not change. The path must exist in that commit:

```sh
git show HEAD~1:power.md
```

```text
fatal: path 'power.md' does not exist in 'HEAD~1'
```

`power.md` exists only on the branch `power`, so `git show power:power.md` works.

To keep the output, send it to a file with `>`. In a file, Git leaves out the decorations such as `(HEAD -> main)`:

```sh
git show HEAD~2 > lena.txt
rm lena.txt
```

## Common pitfalls

> [!WARNING]
> - `git show` with no name shows `HEAD`, not the commit you looked at last.
> - A changed line appears twice in a diff: once with `-` (old) and once with `+` (new).
> - In `<commit>:<path>`, the path starts at the top folder of the repository, and there is no space around the colon.
