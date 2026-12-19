# 创建 Fixup 提交

本步骤将 `hello.txt` 添加到最初引入 `file1.txt` 的更改中。请只操作这段私有练习历史。重写已发布的提交可能会影响协作者。

## 找到目标提交

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
```

最新主题应为 `Added file2.txt`，其后依次是 `Added file1.txt` 和 `Start guide`。状态应为空。当前目标提交是 `HEAD^`。创建新提交前，先记录它的 ID。

```bash
target=$(git rev-parse HEAD^)
git --no-pager show -s --format='%h %s' "$target"
```

只有在主题为 `Added file1.txt` 时，才在同一终端中继续操作。

## 创建 Fixup 提交

```bash
printf 'hello,world\n' > hello.txt
git add hello.txt
git commit --fixup="$target"
git --no-pager log -3 --oneline
```

最新主题应为 `fixup! Added file1.txt`。原提交尚未改变。新提交标明了这项修正应归入哪里。

## 将修正合并进目标提交

```bash
git branch before-fixup
GIT_SEQUENCE_EDITOR=true git rebase -i --autosquash "$target^"
git --no-pager log -3 --oneline
git --no-pager show --name-only --format=%s HEAD^
git --no-pager diff before-fixup HEAD
```

变基从目标提交的父提交之后开始，因此会包含目标提交。Autosquash 会将 fixup 移到目标提交旁边。序列编辑器会按原样接受建议计划。查找主题为 `Added file1.txt` 的提交，其中应同时包含 `file1.txt` 和 `hello.txt`。尖端提交仍会添加 `file2.txt`。最终差异应为空，因为合并前后的文件内容相同。
