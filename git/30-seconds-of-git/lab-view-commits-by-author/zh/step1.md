# 按作者查看提交

本步骤将找出 Hang 编写的两个提交，并在仓库之外保存它们的主题。

```bash
cd /home/labex/project/git-playground
git --no-pager log --format='%an | %cn | %s'
```

这些字段依次是作者、提交者和主题。查找由 `Hang` 编写、由 `Practice Author` 记录的两行。初始提交的作者不同。

## 按作者筛选

```bash
git --no-pager log --author="Hang" --oneline
git --no-pager log --committer="Hang" --oneline
```

第一条命令应输出两行，第二条没有输出。作者筛选会在作者身份信息中匹配模式。常见姓名可能对应多个人，因此必要时请使用更具体的模式。

## 保存报告

```bash
git log --author='<hang@example[.]com>' --format='%s' > ../hang-subjects.txt
cat ../hang-subjects.txt
```

模式中的方括号会让句点按字面匹配，尖括号则将匹配范围限定为该电子邮件地址。确认最新的主题显示在前。

```text
Added file2.txt
Added file1.txt
```
