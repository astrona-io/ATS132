# Show The Change From Two Commits Ago

The repository `~/relay-132-010-02-01` holds the plan of a radio relay. The branch `main` has six commits and a tag `v1.0`. A second branch, `calibrate`, has one commit that is not on `main`.

1. Save what `git show` prints for the commit two before the newest commit on `main` to `two-ago.txt`.
2. Save the full 40-character hash of the commit that the tag `v1.0` names, alone, to `release.txt`.
3. Save the file `calibration.md` as it is in the newest commit of the branch `calibrate` to `calibration.txt`.

All three files go in `~/relay-132-010-02-01`. Stay on `main`. You are done when `astrona submit --watch` shows every check passing. Do not commit the files or change the history.
