# Update Remote Branch After Rewriting History

In this step, you will replace the last commit on an isolated practice remote. Use this procedure only for a private branch where a rewrite has been agreed. For shared history, prefer an additional correcting commit.

## Identify the Expected Remote Tip

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

Check that the remote is `../remote.git`, the current branch is `master` and no file changes are listed. Stop if anything differs. This exercise does not use a hosting account.

```bash
git fetch origin
expected=$(git rev-parse origin/master)
git --no-pager log -1 --oneline "$expected"
git branch before-amend
```

Verify that the latest subject is `Added file2.txt`. Keep this terminal open. The variable `expected` holds the exact commit you reviewed.

## Rewrite the Subject

```bash
git commit --amend -qm "Update file2.txt"
git --no-pager log --oneline --left-right origin/master...master
git --no-pager diff origin/master master
```

There should be a different commit on each side and no file differences. A normal push would reject this non-fast-forward update.

## Push with a Lease

The lease requires the remote branch to remain at the reviewed ID. If it fails, stop and inspect the other changes. Do not replace the expected value or force the push just to get past a rejection.

```bash
git push --force-with-lease=refs/heads/master:"$expected" origin HEAD:refs/heads/master
git --git-dir=../remote.git --no-pager log -1 --oneline master
git --no-pager log -1 --oneline before-amend
```

Expect `Update file2.txt` on the remote and `Added file2.txt` on the backup. A lease checks for a changed tip. It does not decide whether the rewrite is appropriate for collaborators.
