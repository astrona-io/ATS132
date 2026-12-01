# Guided Practice: Name A Commit

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`, and your Git identity is set. Your home folder holds the repository `orbit`: six commits on `main` by Nova Reyes, Kai Okafor and Lena Park, the tag `v1.0`, and the branch `power` with one more commit.

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/orbit
```

## Things to try

1. Show the newest commit with `git show`, then the same commit by its short hash, `git show cf43fac`, and by its branch name, `git show main`.
2. Show the release with `git show v1.0` and the newest commit of the other branch with `git show power`.
3. Count back from `HEAD`: `git log --oneline -n 1 HEAD~1`, `HEAD~2` and `HEAD^`. Which two names point to the same commit?
4. Show only the list of changed files with `git show --stat HEAD~2`.
5. Print a file as it was in an older commit with `git show v1.0:docking.md` and `git show HEAD~3:crew.md`.

## Clean up

`git show` changes nothing, so there is nothing to clean up. The playground is removed when you finish the module.
