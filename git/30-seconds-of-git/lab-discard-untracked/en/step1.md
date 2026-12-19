# Discard Untracked Changes

In this step, you will remove one untracked file after checking exactly what Git plans to delete.

```bash
cd /home/labex/project/git-playground
git status --short
cat new-file.txt notes.txt
```

The two question marks next to each path mean the file is untracked. The first file contains `temporary`. Keep the second file, which contains `keep this`.

## Preview the Cleanup

```bash
git clean -n -- new-file.txt
```

Look for `Would remove new-file.txt`. Stop if you see anything else. The option `-n` only previews removal. On your own projects, back up any valuable untracked work first. Git cannot restore a file it has never saved.

## Remove Only the Practice File

Run the following command only in the prepared directory, with the same path you previewed.

```bash
git clean -f -- new-file.txt
git status --short
cat notes.txt
```

The option `-f` permits deletion. Expect `?? notes.txt` and the text `keep this`. The path after `--` limited the operation. An unrestricted cleanup could also remove other untracked files.
