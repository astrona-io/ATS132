# Count Back From HEAD

Very often, the commit you want is a few steps behind the one you are on: the commit before the last one, or the one two before that. Copying hashes from the log works, but it is slow and easy to get wrong. Git lets you count back instead.

## The tilde: count back along the line

`HEAD~1` means "one commit before `HEAD`". The commit before a commit is called its parent. `HEAD~2` is the parent of the parent, two commits back, and so on. Show the three newest commits by their relative names:

```sh
cd ~/orbit
git log --oneline -n 1 HEAD
git log --oneline -n 1 HEAD~1
git log --oneline -n 1 HEAD~2
```

```text
cf43fac (HEAD -> main) Set the docking speed
9519be4 (tag: v1.0) Explain the airlock check
83e6701 Add Lena to the crew
```

`-n 1` keeps only the first commit of each log, the one you named. `HEAD~` without a number means `HEAD~1`.

## The caret: the first parent

`HEAD^` also means "the parent of `HEAD`". Each extra `^` goes one more step back:

```sh
git log --oneline -n 1 HEAD^
git log --oneline -n 1 HEAD^^
```

```text
9519be4 (tag: v1.0) Explain the airlock check
83e6701 Add Lena to the crew
```

On a straight line of commits, `HEAD^` and `HEAD~1` name the same commit, and so do `HEAD^^` and `HEAD~2`. They differ only at a merge commit, a commit with two parents that joins two branches. There, `~` always follows the first parent, and a number after `^` picks one parent: `HEAD^2` is the second parent. The course on branches and merging shows merge commits. Until then, use `~` with a number; it is easier to read.

![Diagram: the line of commits on main. HEAD points to cf43fac. HEAD~1 and HEAD^ point to 9519be4, HEAD~2 and HEAD^^ point to 83e6701, HEAD~3 points to 32dd03f.](images/count-back.svg)

## Count back from any name

`~` and `^` work after any name, not only after `HEAD`. One commit before the release:

```sh
git log --oneline -n 1 v1.0~1
```

```text
83e6701 Add Lena to the crew
```

The commit before the newest commit on `power`:

```sh
git log --oneline -n 1 power~1
```

```text
9519be4 (tag: v1.0) Explain the airlock check
```

That is where `power` split off from `main`. A hash works too: `cf43fac~1` is `9519be4`.

## Counting too far

`main` has six commits, so `HEAD~5` is the first one. There is nothing before it:

```sh
git show HEAD~9
```

```text
fatal: ambiguous argument 'HEAD~9': unknown revision or path not in the working tree.
Use '--' to separate paths from revisions, like this:
'git <command> [<revision>...] -- [<file>...]'
```

Remember that relative names depend on where `HEAD` is. After your next commit, `HEAD~1` is the commit that is `HEAD` now. When you write down a commit for later, write its hash.

## Common pitfalls

> [!WARNING]
> - `HEAD~2` is two commits back, not the second commit of the project.
> - Relative names move with `HEAD`. Use a hash or a tag to name a commit for good.
> - Some shells treat `^` as a special character. In `sh` and `bash` it works as typed; in `zsh` with certain settings, quote it: `git show 'HEAD^'`.
