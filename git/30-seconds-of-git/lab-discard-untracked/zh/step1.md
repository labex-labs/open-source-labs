# 丢弃未跟踪的更改

本步骤将在确认 Git 计划删除的内容后，移除一个未跟踪文件。

```bash
cd /home/labex/project/git-playground
git status --short
cat new-file.txt notes.txt
```

每个路径旁边的两个问号表示该文件未被跟踪。第一个文件包含 `temporary`。请保留第二个文件，它包含 `keep this`。

## 预览清理操作

```bash
git clean -n -- new-file.txt
```

查找 `Would remove new-file.txt`。如果看到其他内容，请停止。`-n` 选项只预览删除操作。在自己的项目中，请先备份有价值的未跟踪内容。Git 无法恢复它从未保存过的文件。

## 只删除练习文件

仅在准备好的目录中运行以下命令，并使用刚才预览过的同一路径。

```bash
git clean -f -- new-file.txt
git status --short
cat notes.txt
```

`-f` 选项允许执行删除。预期会看到 `?? notes.txt` 和文本 `keep this`。`--` 后面的路径限制了操作范围。不加路径限制的清理也可能删除其他未跟踪文件。
