# Create a Fixup Commit

In this step, you will add `hello.txt` to the change that introduced `file1.txt`. Use only this private practice history. Rewriting published commits can disrupt collaborators.

## Locate the Target

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
```

The latest subject should be `Added file2.txt`, followed by `Added file1.txt` and `Start guide`. The status should be empty. The target is currently `HEAD^`. Record its ID before creating another commit.

```bash
target=$(git rev-parse HEAD^)
git --no-pager show -s --format='%h %s' "$target"
```

Continue in the same terminal only if the subject is `Added file1.txt`.

## Create the Fixup

```bash
printf 'hello,world\n' > hello.txt
git add hello.txt
git commit --fixup="$target"
git --no-pager log -3 --oneline
```

The latest subject should be `fixup! Added file1.txt`. The original commit is still unchanged. The new commit identifies where the correction belongs.

## Fold the Correction into the Target

```bash
git branch before-fixup
GIT_SEQUENCE_EDITOR=true git rebase -i --autosquash "$target^"
git --no-pager log -3 --oneline
git --no-pager show --name-only --format=%s HEAD^
git --no-pager diff before-fixup HEAD
```

The rebase starts after the target's parent, so it includes the target. Autosquash moves the fixup next to it. The sequence editor accepts the proposed plan unchanged. Look for `file1.txt` and `hello.txt` together under `Added file1.txt`. The tip still adds `file2.txt`. The final diff should be empty because the combined file contents stayed the same.
