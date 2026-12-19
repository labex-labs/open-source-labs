# Merge a Branch and Create a Merge Commit

In this step, you will make one change on a feature branch and merge it into `master`. The prepared repository contains a single commit.

## Create the Feature

```bash
cd /home/labex/project/git-playground
git switch -c feature-branch
printf 'New line\n' >> README.md
git add README.md
git commit -qm "Add new line to README.md"
git --no-pager log --oneline --decorate
```

Look for `feature-branch` on the new commit. The branch `master` still points to its parent. A normal merge could advance `master` directly to the feature tip. This is called a fast-forward.

## Create a Merge Commit

```bash
git switch master
git merge --no-ff feature-branch -m "Merge feature-branch"
git --no-pager log --graph --oneline --decorate
git --no-pager show -s --format='%P' HEAD
cat README.md
```

The option `--no-ff` requests a merge commit even when a fast-forward is possible. Look for two parent IDs on one line. The first is the former tip of `master` and the second is the tip of `feature-branch`. The final line of the file should be `New line`.

```bash
git --no-pager diff HEAD^1 HEAD -- README.md
git --no-pager diff HEAD^2 HEAD -- README.md
```

The first diff shows the added line. The second should be empty because the merged file matches the feature version.
