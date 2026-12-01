# Show The Change From Two Commits Ago — Solution

You solve this lab with relative names, a tag name and `git show`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

Move into the repository and draw the whole history:

```sh
cd ~/relay-132-010-02-01
git log --oneline --graph --all
```

```text
* f2a1ad9 (HEAD -> main) Fix the relay channel
* 85299b3 Lower the antenna power
| * 225bd4b (calibrate) Add the calibration notes
|/  
* 59a08c2 Add the relay schedule
* 7250e3d (tag: v1.0) Point the antenna north
* 9878438 Add the antenna settings
* 4abd05c Add the relay plan
```

`HEAD` is on `main`, at `f2a1ad9`. The branch `calibrate` split off at `59a08c2`.

## Step 2: the commit two ago (check `two-ago`)

`HEAD~1` is `85299b3`, so `HEAD~2` is `59a08c2`. Show it:

```sh
git show HEAD~2
```

```text
commit 59a08c262271042e36d3324bb31421d5852408d7
Author: Kai Okafor <kai@starfleet.example>
Date:   Tue Aug 4 11:30:00 2026 +0000

    Add the relay schedule

diff --git a/schedule.md b/schedule.md
new file mode 100644
index 0000000..6a8e51b
--- /dev/null
+++ b/schedule.md
@@ -0,0 +1,4 @@
+# Relay schedule
+
+- 06:00 to 18:00: relay on
+- 18:00 to 06:00: relay off
```

Kai added the file `schedule.md`: `new file mode` and `--- /dev/null` say that the file did not exist before. Save the same output:

```sh
git show HEAD~2 > two-ago.txt
```

## Step 3: the hash of the release (check `release-hash`)

The log shows only the short hash of `v1.0`. The long form of `git log` shows the full one:

```sh
git log -n 1 v1.0
```

```text
commit 7250e3d402957e7e554680ff4cd525d2e0ff5377 (tag: v1.0)
Author: Lena Park <lena@starfleet.example>
Date:   Mon Aug 3 10:20:00 2026 +0000

    Point the antenna north
```

Save the 40 characters after `commit`, without the tag:

```sh
echo 7250e3d402957e7e554680ff4cd525d2e0ff5377 > release.txt
```

## Step 4: a file from another branch (check `branch-file`)

`calibration.md` does not exist on `main`, so it is not in your folder. Print it from the branch, without switching:

```sh
git show calibrate:calibration.md
```

```text
# Calibration

- Antenna gain: 12 dB
- Noise floor: -110 dBm
```

Save it:

```sh
git show calibrate:calibration.md > calibration.txt
```

## Step 5: submit

You are still on `main`, and the three files are new and untracked:

```sh
git status --short
```

```text
?? calibration.txt
?? release.txt
?? two-ago.txt
```

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

## Common pitfalls

> [!WARNING]
> - `HEAD~2` is two commits back from `HEAD`. Counting the newest commit as one gives `85299b3`, which is `HEAD~1`.
> - `release.txt` needs the full hash. `7250e3d` from `--oneline` is too short for this check.
> - `git show calibrate` prints the commit and its diff, not the file. Write `calibrate:calibration.md`.
