# 重写历史后更新远程分支

本步骤将在隔离的练习远程仓库上替换最后一个提交。仅当已同意重写的私有分支时，才使用此流程。对于共享历史，优先创建一个额外的更正提交。

## 确认预期的远程尖端

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

确认远程地址为 `../remote.git`，当前分支是 `master`，并且没有列出文件更改。若有任何不同，请停止。本练习不会使用托管服务账号。

```bash
git fetch origin
expected=$(git rev-parse origin/master)
git --no-pager log -1 --oneline "$expected"
git branch before-amend
```

确认最新主题是 `Added file2.txt`。保持此终端打开。变量 `expected` 保存了你已审查的确切提交 ID。

## 重写提交主题

```bash
git commit --amend -qm "Update file2.txt"
git --no-pager log --oneline --left-right origin/master...master
git --no-pager diff origin/master master
```

两侧都应各有一个不同的提交，且文件没有差异。普通推送会拒绝这项非快进更新。

## 使用租约推送

租约要求远程分支仍指向已审查的 ID。如果操作失败，请停止并检查其他更改。不要替换预期值，也不要为了绕过拒绝而盲目强制推送。

```bash
git push --force-with-lease=refs/heads/master:"$expected" origin HEAD:refs/heads/master
git --git-dir=../remote.git --no-pager log -1 --oneline master
git --no-pager log -1 --oneline before-amend
```

预期远程提交主题为 `Update file2.txt`，备份分支的主题为 `Added file2.txt`。租约会检查远程尖端是否发生变化，但不会替你判断此次重写是否适合协作者。
