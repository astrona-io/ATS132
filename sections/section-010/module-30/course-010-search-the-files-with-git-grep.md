# Search The Files With git grep

Before you can ask who wrote a line, you have to find it. In a small project you can open each file. In a project with hundreds of files, you search. `git grep` searches the files that Git tracks, and only those: it skips the `.git` folder and files Git ignores or does not know yet.

## Search for a word

Give `git grep` the text to look for:

```sh
cd ~/orbit
git grep station
```

```text
README.md:# Orbit station
README.md:The log of the Orbit research station.
docking.md:1. Call the station on channel 4.
docking.md:2. Match the speed of the station: 0.1 m/s.
```

Each line of the output is one matching line: the file, a colon and the line itself. The search is case sensitive. `station` matches `station`, but not `Station`.

To search text with spaces, put it in quotes:

```sh
git grep "channel 4"
```

```text
docking.md:1. Call the station on channel 4.
```

When nothing matches, `git grep` prints nothing.

## Add line numbers

`-n` adds the number of each line, between the file and the text:

```sh
git grep -n station
```

```text
README.md:1:# Orbit station
README.md:3:The log of the Orbit research station.
docking.md:3:1. Call the station on channel 4.
docking.md:4:2. Match the speed of the station: 0.1 m/s.
```

`docking.md:4` means line 4 of `docking.md`. You need that number for `git blame` on the next page.

## Ignore capital letters

`-i` ignores the difference between capital and small letters:

```sh
git grep orbit
git grep -i orbit
```

```text
README.md:# Orbit station
README.md:The log of the Orbit research station.
```

The first command found nothing, because the file says `Orbit`. The second found both lines.

## Whole words, and only file names

`-w` matches whole words only, so `Kai` does not match `Kaiser`. `-l` prints only the names of the files that match, and `-c` the number of matching lines in each file:

```sh
git grep -l Nova
git grep -c Nova
```

```text
crew.md
crew.md:1
```

## Search an older commit or another branch

Put a commit name after the text, and `git grep` searches the files as they were in that commit:

```sh
git grep -n speed v1.0
```

```text
v1.0:docking.md:4:2. Match the speed of the station.
```

Each line now starts with the name you gave. At `v1.0`, the speed had no number yet. A branch name works the same way. `power.md` exists only on the branch `power`:

```sh
git grep -n Solar
git grep -n Solar power
```

```text
power:power.md:3:Solar panels: 12 kW
```

The first search, on your files, found nothing. The second searched the branch `power`.

## Find a spelling mistake

The search that this module follows:

```sh
git grep -n recieve
```

```text
docking.md:6:4. Wait until you recieve the green light.
```

The correct spelling is "receive". Line 6 of `docking.md` has the mistake. The next page finds who wrote it.

## Common pitfalls

> [!WARNING]
> - `git grep` searches only tracked files. A new file that you have not added yet is not searched.
> - The search is case sensitive unless you add `-i`.
> - Without `-n`, the output has no line numbers. Add `-n` before you go on to `git blame`.
