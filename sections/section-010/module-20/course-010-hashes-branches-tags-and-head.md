# Hashes, Branches, Tags And HEAD

When you ask Git to show a commit, you must tell it which one. Git understands several kinds of names for the same commit. Some never change and some move on with every new commit. Knowing which is which keeps you from showing, or later changing, the wrong commit.

Start with the short history of `orbit`:

```sh
cd ~/orbit
git log --oneline --graph --all
```

```text
* cf43fac (HEAD -> main) Set the docking speed
| * 02386a8 (power) Add the power budget
|/  
* 9519be4 (tag: v1.0) Explain the airlock check
* 83e6701 Add Lena to the crew
* 32dd03f Add the docking procedure
* 420a54b Add the crew list
* 585aa6c Add the station README
```

## The hash

Every commit has a hash, its unique ID: 40 characters of the digits `0` to `9` and the letters `a` to `f`. Git calculates it from everything in the commit: the files, the author, the date, the message and the commit before it. Change any of these, and you get a different hash. So a hash names exactly one commit, forever, in every copy of the repository.

The long form of `git log` shows the full hash. `--oneline` shows only the first seven characters, the short hash. You can use any start of the hash that is long enough to be unique, and at least four characters long. These three commands show the same commit:

```sh
git show cf43fac474f6c1f5c7f1dfbd3899332f1a8d030d
git show cf43fac
git show cf43
```

Each one starts with the full hash:

```text
commit cf43fac474f6c1f5c7f1dfbd3899332f1a8d030d (HEAD -> main)
Author: Nova Reyes <nova@starfleet.example>
Date:   Sun Jun 7 09:30:00 2026 +0000

    Set the docking speed
```

`git show` prints more after these lines: the change itself. The page Show A Commit explains that part. A hash that matches nothing fails:

```sh
git show 9
```

```text
fatal: ambiguous argument '9': unknown revision or path not in the working tree.
Use '--' to separate paths from revisions, like this:
'git <command> [<revision>...] -- [<file>...]'
```

## Branch names

A branch is a name that points to the newest commit of one line of work. `git branch` lists them, with a star at the branch you are on:

```sh
git branch
```

```text
* main
  power
```

Wherever Git expects a commit, you can write a branch name instead of a hash. `git show power` shows the newest commit on `power`, `02386a8`. A branch name moves: when you commit on `main`, `main` points to the new commit. So `main` names a different commit tomorrow than today.

## Tag names

A tag is a name for one commit that does not move. Teams use tags for releases, such as `v1.0`. `git tag` lists them:

```sh
git tag
```

```text
v1.0
```

`git show v1.0` shows `9519be4`, today and after any number of new commits. The course on branches shows how to make tags.

## HEAD

`HEAD` is Git's name for the commit you are on now. Usually it points to a branch, and the branch points to a commit. You can see this in a small file inside `.git`:

```sh
cat .git/HEAD
```

```text
ref: refs/heads/main
```

`refs/heads/main` is the full name of the branch `main`. So `HEAD` means `main`, and `main` means `cf43fac`. That is what `(HEAD -> main)` in the log says. When you commit, the new commit goes on the branch `HEAD` points to. When you switch to another branch, `HEAD` points there instead.

`HEAD` is the default for many commands: `git show` with no name shows `HEAD`, and `git log` starts at `HEAD`.

![Diagram: three kinds of names in orbit. HEAD points to the branch main, main points to cf43fac, the branch power points to 02386a8 and the tag v1.0 points to 9519be4. Branches move with new commits; the tag stays.](images/names.svg)

All these names only read the history. Using a name never changes a commit.

## Common pitfalls

> [!WARNING]
> - A branch name moves with every new commit. To name one commit for good, use its hash or a tag.
> - A short hash needs at least four characters, and more when two commits start the same way.
> - `HEAD` is written in capital letters. On Linux, `git show head` fails.
