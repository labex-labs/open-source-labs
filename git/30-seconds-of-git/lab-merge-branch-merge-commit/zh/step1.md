# 合并分支并创建合并提交

本步骤将在功能分支上进行一项更改，然后将其合并到 `master`。准备好的仓库只包含一个提交。

## 创建功能分支

```bash
cd /home/labex/project/git-playground
git switch -c feature-branch
printf 'New line\n' >> README.md
git add README.md
git commit -qm "Add new line to README.md"
git --no-pager log --oneline --decorate
```

查看新提交上的 `feature-branch`。分支 `master` 仍指向它的父提交。普通合并可以直接将 `master` 前移到功能分支的尖端，这称为快进。

## 创建合并提交

```bash
git switch master
git merge --no-ff feature-branch -m "Merge feature-branch"
git --no-pager log --graph --oneline --decorate
git --no-pager show -s --format='%P' HEAD
cat README.md
```

即使可以快进，`--no-ff` 选项也会请求创建合并提交。查找同一行上的两个父提交 ID。第一个是原来的 `master` 尖端，第二个是 `feature-branch` 的尖端。文件最后一行应为 `New line`。

```bash
git --no-pager diff HEAD^1 HEAD -- README.md
git --no-pager diff HEAD^2 HEAD -- README.md
```

第一条差异显示新增行。第二条应为空，因为合并后的文件与功能分支版本相同。
