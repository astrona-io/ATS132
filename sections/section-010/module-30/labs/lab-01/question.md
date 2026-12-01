# Find Who Introduced A Typo

The repository `~/station-132-010-03-01` holds the procedures of a research module: six commits on `main` by three people. One tracked file misspells "separate" as `seperate`.

1. Save what `git grep -n seperate` prints to `typo-lines.txt`.
2. Find the commit that first wrote `seperate`, and save its hash alone (short or full) to `typo-commit.txt`.
3. Save the author's name of that commit on line 1 of `typo-author.txt`, and its date as `YYYY-MM-DD` on line 2.

All three files go in `~/station-132-010-03-01`. You are done when `astrona submit --watch` shows every check passing. Do not fix the typo, commit the files or change the history.
