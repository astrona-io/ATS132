# Summary

`git log` lists the commits of the branch you are on, newest first. The long form shows each commit's hash, author, date and message. `--oneline` prints one line per commit with the short hash, the decorations and the first line of the message. Decorations such as `(HEAD -> main)` and `(tag: v1.0)` show which names point to a commit. A long log opens in the pager: Space moves on and `q` quits.

`-n <number>` (or `-<number>`) limits the log to the newest commits. `--all` adds the commits of every branch, and `--graph` draws how the commits connect, so `git log --oneline --graph --all` shows the shape of the whole history.

Filters keep only the commits you ask for. `--author=<pattern>` matches part of the author's name or email address, case-sensitively. `-- <path>` at the end keeps only the commits that changed that path. The last line of a file's log is the commit that added the file. Filters and the other options combine freely.

`git shortlog` groups the commits by author. `-s` prints only the counts and `-n` sorts by them, so `git shortlog -sn` ranks the authors. Outside a terminal, name a branch, as in `git shortlog -sn HEAD`.

Key facts to remember:

- Without `--all`, commits on other branches are not shown and not counted.
- Write `--` before a path; then a path that no commit touched gives an empty result instead of an error.
- `-n` limits the commits in `git log` but sorts the authors in `git shortlog`.
- Reading the log never changes the repository.

<!-- astrona:playground:destroy -->
