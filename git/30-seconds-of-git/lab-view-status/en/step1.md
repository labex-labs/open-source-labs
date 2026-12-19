# View Current Status

In this step, you will read the current branch and file states, then see how staging changes the report.

```bash
cd /home/labex/project/git-playground
git status
git status --short
```

Find `master` in the long output. The short form should show a space and `M` before `README.md`, and two question marks before `notes.txt`. The first column describes the index relative to the current commit. The second describes the working tree relative to the index. The pair `??` marks a new untracked path.

## Compare the Two Columns

Stage only the tracked file, then add another line to the working copy.

```bash
git add README.md
printf 'local draft\n' >> README.md
git status --short
git --no-pager diff --cached
git --no-pager diff
```

Look for `MM README.md`. The cached diff shows `hello,labex`. The unstaged diff shows `local draft`. The untracked file is absent from both diffs.

## Save the Current Status

```bash
git status --porcelain=v1 > ../status.txt
cat ../status.txt
```

The file is outside the repository, so it does not add an entry to its own report. Leave the changes in place and compare the two lines.

```text
MM README.md
?? notes.txt
```
