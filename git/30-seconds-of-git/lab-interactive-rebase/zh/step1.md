# 执行交互式变基

本步骤将在私有分支上合并最新的两个提交。请只在准备好的仓库中执行这次重写。

## 检查起始状态

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
git branch before-squash
```

确认最新的两个主题依次为 `Added file2.txt` 和 `Added file1.txt`。如果状态显示有更改，请停止。分支 `before-squash` 会保留原始提交。

## 规划变基

交互式命令 `git rebase -i HEAD~2` 会按从旧到新的顺序列出这两个提交。第一行应保留 `pick`。将第二项操作改为 `squash`，以便与前一个提交合并。随后 Git 会打开消息编辑器。

下面的命令使用 GNU `sed` 为这段特定历史执行这两项编辑器操作。只运行一次。它会修改第二项操作，并填写合并后的主题。

```bash
GIT_SEQUENCE_EDITOR="sed -i '2s/^pick /squash /'" GIT_EDITOR="sed -i -e '1c Added file1.txt and file2.txt' -e '2,\$d'" git rebase -i HEAD~2
```

如果 Git 因冲突而暂停，请检查 `git status`。解决冲突并暂存受影响的文件后，使用 `git rebase --continue`。若要放弃正在进行的变基，使用 `git rebase --abort`。

## 比较结果

```bash
git --no-pager log --oneline
git --no-pager show --name-only --format=%s HEAD
git --no-pager diff before-squash HEAD
```

预期只剩两个提交，`Added file1.txt and file2.txt` 位于 `Start guide` 上方。新主题下应同时列出两个文件名。最后一条命令应无输出。重写会改变提交 ID，因此重写共享分支前请先与协作者协调。
