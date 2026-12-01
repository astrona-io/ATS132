# Guided Practice: Read The Log

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`, and your Git identity is set. Your home folder holds the repository `orbit`: six commits on `main` by Nova Reyes, Kai Okafor and Lena Park, the tag `v1.0`, and the branch `power` with one more commit.

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/orbit
```

## Things to try

1. Run `git log`, then `git log --oneline`. Leave the pager with `q` if it opens.
2. Show only the two newest commits with `git log --oneline -n 2`.
3. Draw every branch with `git log --oneline --graph --all`, and compare it with the same command without `--all`.
4. Show Kai's commits with `git log --oneline --author=Kai`, and the history of one file with `git log --oneline -- docking.md`. Which commit added `docking.md`?
5. Find the commit that added `power.md`. It is on another branch.
6. Count the commits of each author with `git shortlog -sn`, then with `git shortlog -sn --all`.

## Clean up

Reading the history changes nothing, so there is nothing to clean up. The playground is removed when you finish the module.
