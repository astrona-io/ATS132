# Find The Commit That Added A File

The repository `~/beacon-132-010-01-01` holds the log of a signal beacon: seven commits on `main` by three people, changing `beacon.md`, `log.md` and `schedule.md`.

1. Save the history of `beacon.md` alone, one line per commit as `git log --oneline` prints it, to `beacon-history.txt`.
2. Find the commit that added `beacon.md`, and save its hash alone (short or full) to `added.txt`.
3. Save the number of commits of each author, busiest first, as `git shortlog -sn` prints it, to `authors.txt`.

All three files go in `~/beacon-132-010-01-01`. You are done when `astrona submit --watch` shows every check passing. Do not commit the files or change the history.
