# Perform an Interactive Rebase

In this step, you will combine the two newest commits on a private branch. Perform this rewrite only in the prepared repository.

## Review the Starting Point

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
git branch before-squash
```

Check that the latest two subjects are `Added file2.txt` and `Added file1.txt`, in that order. Stop if the status shows changes. The branch `before-squash` preserves the original commits.

## Plan the Rebase

The interactive command `git rebase -i HEAD~2` lists those commits oldest first. The first line should keep `pick`. Change the second action to `squash` to combine it with the preceding commit. Git then opens a message editor.

The following command performs those two editor actions for this exact history using GNU `sed`. Run it once. It changes the second action and supplies the combined subject.

```bash
GIT_SEQUENCE_EDITOR="sed -i '2s/^pick /squash /'" GIT_EDITOR="sed -i -e '1c Added file1.txt and file2.txt' -e '2,\$d'" git rebase -i HEAD~2
```

If Git stops for a conflict, inspect `git status`. After resolving and staging the affected files, use `git rebase --continue`. To abandon an in-progress rebase, use `git rebase --abort`.

## Compare the Results

```bash
git --no-pager log --oneline
git --no-pager show --name-only --format=%s HEAD
git --no-pager diff before-squash HEAD
```

Expect just two commits, with `Added file1.txt and file2.txt` above `Start guide`. Both filenames should appear under the new subject. The last command should show no differences. Rewriting changes commit IDs, so coordinate with collaborators before rewriting shared branches.
