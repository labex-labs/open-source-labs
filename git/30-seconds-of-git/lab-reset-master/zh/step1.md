# 将本地 master 分支重置为与远程分支一致

本步骤将在保留指向你自己提交的独立引用的同时，使本地 `master` 与 `origin/master` 一致。请只在这个一次性仓库中操作。

## 检查目标

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

确认两个地址都是 `../remote.git`，并且当前分支是 `master`。如果存在文件更改，请停止。备份分支只能保护已提交的工作。

```bash
git fetch origin
git --no-pager log --oneline origin/master..master
git --no-pager log --oneline master..origin/master
git branch saved-local
```

本地分支包含 `Keep a local idea`。远程一侧包含 `Added file2.txt` 和 `Added file1.txt`。现在，分支 `saved-local` 会保留本地尖端。在共享项目中，如果你想整合两边的工作，可以考虑合并或变基。

## 与获取到的快照保持一致

硬重置会丢弃已跟踪路径的暂存和未暂存更改，也可能移除阻碍操作的未跟踪文件。使用前请备份有价值的工作。

```bash
git reset --hard origin/master
git rev-list --left-right --count master...origin/master
git status --short
git --no-pager show saved-local:idea.txt
```

两个计数都应为 `0`。状态中不应列出任何已更改文件。工作树中不再有 `idea.txt`，但最后一条命令仍会从已保存的提交中显示 `local idea`。无需推送。
