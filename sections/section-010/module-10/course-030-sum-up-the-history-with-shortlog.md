# Sum Up The History With Shortlog

Sometimes you do not need every commit, only an overview: who works on this project, and how much? Release notes often list the changes grouped by person, too. `git shortlog` does that. It groups the commits by author and lists each author's commit messages under their name.

## Group the commits by author

```sh
cd ~/orbit
git shortlog
```

```text
Kai Okafor (2):
      Add the crew list
      Explain the airlock check

Lena Park (1):
      Add Lena to the crew

Nova Reyes (3):
      Add the station README
      Add the docking procedure
      Set the docking speed

```

The authors are in alphabetical order. The number in brackets is the number of commits, and the messages under each name run from oldest to newest, the other way round from `git log`.

## Count the commits

For a quick count, two options shorten the output. `-s` (summary) prints only the number of commits per author, and `-n` (numbered) sorts the authors by that number, the busiest first:

```sh
git shortlog -sn
```

```text
     3	Nova Reyes
     2	Kai Okafor
     1	Lena Park
```

Careful: in `git shortlog`, `-n` means "sort by number". In `git log`, `-n 2` means "at most two commits". The same letter means different things in different commands, which is why it pays to look things up with `git shortlog -h`.

## Other branches and other ranges

Like `git log`, `git shortlog` reads only the branch you are on. Lena's second commit is on `power`, so add `--all` to count it:

```sh
git shortlog -sn --all
```

```text
     3	Nova Reyes
     2	Kai Okafor
     2	Lena Park
```

You can also give a branch or a tag name. `git shortlog -sn v1.0` counts only the commits up to the release `v1.0`. The next module explains these names.

## In a script

`git shortlog` has one surprise. When it does not run in a terminal, for example inside a script or a pipeline, and you name no branch, it waits for a log on its input instead of reading the repository. Name the branch you want, and it works everywhere:

```sh
git shortlog -sn HEAD
```

`HEAD` means "the commit you are on now". Saving the output to a file with `>` in your terminal works without it, because the input is still your keyboard.

`git shortlog` only reads the history; it changes nothing.

## Common pitfalls

> [!WARNING]
> - `-n` sorts by the number of commits in `git shortlog`, but limits the number of commits in `git log`.
> - Without `--all`, commits on other branches are not counted.
> - If `git shortlog` seems to hang, it is waiting for input. Press Ctrl+C and name a branch, for example `git shortlog -sn HEAD`.
