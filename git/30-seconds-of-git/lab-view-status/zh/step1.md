# 查看当前状态

本步骤将查看当前分支和文件状态，再观察暂存操作如何改变报告。

```bash
cd /home/labex/project/git-playground
git status
git status --short
```

在长格式输出中查找 `master`。简短格式应在 `README.md` 前显示一个空格和 `M`，并在 `notes.txt` 前显示两个问号。第一列表示索引相对于当前提交的状态，第二列表示工作树相对于索引的状态。`??` 这一组合表示新建的未跟踪路径。

## 比较两列状态

只暂存已跟踪文件，然后在工作副本中再添加一行。

```bash
git add README.md
printf 'local draft\n' >> README.md
git status --short
git --no-pager diff --cached
git --no-pager diff
```

查找 `MM README.md`。已暂存的差异显示 `hello,labex`，未暂存的差异显示 `local draft`。未跟踪文件不会出现在这两个差异中。

## 保存当前状态

```bash
git status --porcelain=v1 > ../status.txt
cat ../status.txt
```

文件位于仓库之外，因此不会在它自己的报告中新增条目。保留这些更改，并核对这两行。

```text
MM README.md
?? notes.txt
```
