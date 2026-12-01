# Find Who Introduced A Typo — Solution

You solve this lab with `git grep` to find the line, `git blame` to find the last change, and `git blame` on the parent to look past it. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

```sh
cd ~/station-132-010-03-01
git log --oneline
```

```text
1a8b167 (HEAD -> main) Link the procedures
fd34e07 Shorten the seal wait
b4ead3f Add the storage rules
951aada Add the hatch checks
90dfb08 Add the hatch procedure
1144722 Add the station README
```

## Step 2: find the typo (check `typo-lines`)

```sh
git grep -n seperate
```

```text
hatch.md:5:3. Close the seperate seal and wait 2 minutes.
```

Line 5 of `hatch.md`. The correct spelling in `storage.md` does not match, because `git grep` looks for the exact text. Save the output:

```sh
git grep -n seperate > typo-lines.txt
```

## Step 3: blame the line

```sh
git blame -L 5,5 hatch.md
```

```text
fd34e077 (Lena Park 2026-09-05 13:15:00 +0000 5) 3. Close the seperate seal and wait 2 minutes.
```

The blame names Lena Park's commit `fd34e077`, "Shorten the seal wait". Look at what it changed:

```sh
git show --stat fd34e07
```

```text
commit fd34e0775b3489ec830c49ff9d525c5deb44dd3c
Author: Lena Park <lena@starfleet.example>
Date:   Sat Sep 5 13:15:00 2026 +0000

    Shorten the seal wait

 hatch.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
```

The message talks about the wait time, not the seal. This commit changed the line, but it may not have written the typo. Look past it.

## Step 4: blame the parent (check `typo-commit`)

Blame the same line in the commit before Lena's change:

```sh
git blame -L 5,5 fd34e07~1 -- hatch.md
```

```text
951aadac (Kai Okafor 2026-09-03 10:30:00 +0000 5) 3. Close the seperate seal and wait 3 minutes.
```

Before Lena's commit, the line said `3 minutes`, and it already had the typo. Kai Okafor wrote it in `951aadac`. Confirm with the diff:

```sh
git show 951aada
```

```text
commit 951aadacbe03440897d88e7a0a0c14dcc76767f1
Author: Kai Okafor <kai@starfleet.example>
Date:   Thu Sep 3 10:30:00 2026 +0000

    Add the hatch checks

diff --git a/hatch.md b/hatch.md
index a62f31d..d249b66 100644
--- a/hatch.md
+++ b/hatch.md
@@ -2,3 +2,5 @@
 
 1. Check the pressure on both sides.
 2. Open the inner hatch.
+3. Close the seperate seal and wait 3 minutes.
+4. Open the outer hatch.
```

The line is new in this commit, marked `+`. One step further back, the line does not exist:

```sh
git blame -L 5,5 951aada~1 -- hatch.md
```

```text
fatal: file hatch.md has only 4 lines
```

So `951aada` first wrote `seperate`. Save the hash:

```sh
echo 951aada > typo-commit.txt
```

## Step 5: the author and the date (check `typo-author`)

The blame and the header of `git show` give both: Kai Okafor, 2026-09-03. Write them on two lines:

```sh
printf 'Kai Okafor\n2026-09-03\n' > typo-author.txt
cat typo-author.txt
```

```text
Kai Okafor
2026-09-03
```

## Step 6: submit

```sh
git status --short
```

```text
?? typo-author.txt
?? typo-commit.txt
?? typo-lines.txt
```

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

## Common pitfalls

> [!WARNING]
> - The blame of the current file names Lena Park, who only changed the wait time. The typo is older.
> - The date is the date of Kai's commit, 2026-09-03, not the date of Lena's change.
> - Do not fix the typo and commit. The checks compare the answers with the starting history.
