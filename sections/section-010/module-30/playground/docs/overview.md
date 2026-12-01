# Guided Practice: Find Who Changed A Line

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`, and your Git identity is set. Your home folder holds the repository `orbit`: six commits on `main` by Nova Reyes, Kai Okafor and Lena Park, the tag `v1.0`, and the branch `power` with one more commit.

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/orbit
```

## Things to try

1. Run `git blame docking.md` and find who wrote each line and when.
2. Show only lines 4 to 6 with `git blame -L 4,6 docking.md`, then show the commit of one line with `git show <hash>`.
3. Run `git blame crew.md` and `git blame v1.0 -- docking.md`.
4. Search the project with `git grep station`, then with `-n` for line numbers and `-i` to ignore case.
5. Find the misspelled word `recieve` with `git grep -n recieve`, and then find who wrote it with `git blame`.
6. Search an older version with `git grep -n speed v1.0`.

## Clean up

`git blame` and `git grep` change nothing, so there is nothing to clean up. The playground is removed when you finish the module.
