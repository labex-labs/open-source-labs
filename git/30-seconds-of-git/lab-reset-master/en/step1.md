# Reset Local Master Branch to Match Remote

In this step, you will make your local `master` match `origin/master` while keeping a separate reference to your own commit. Work only in this disposable repository.

## Check the Target

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

Confirm that both addresses are `../remote.git` and the branch is `master`. Stop if there are file changes. A backup branch protects committed work only.

```bash
git fetch origin
git --no-pager log --oneline origin/master..master
git --no-pager log --oneline master..origin/master
git branch saved-local
```

The local branch has `Keep a local idea`. The remote side has `Added file2.txt` and `Added file1.txt`. The branch `saved-local` now preserves your local tip. In a shared project, consider merging or rebasing if you want both lines of work together.

## Match the Fetched Snapshot

A hard reset discards staged and unstaged changes to tracked paths. It can also remove untracked files that are in the way. Back up any valuable work before using it.

```bash
git reset --hard origin/master
git rev-list --left-right --count master...origin/master
git status --short
git --no-pager show saved-local:idea.txt
```

The two counts should both be `0`. Status should list no changed files. The working tree no longer contains `idea.txt`, but the last command still prints `local idea` from the saved commit. No push was necessary.
