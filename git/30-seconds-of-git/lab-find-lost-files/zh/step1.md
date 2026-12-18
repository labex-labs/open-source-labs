# 查找丢失的文件

你在 `git-playground` 仓库中开发项目时，发现有些文件不见了。你不清楚它们何时被删除，也不知道该如何恢复。你的任务是用 Git 查找仓库中丢失的文件和提交。

1. 克隆 `git-playground` 仓库。

```shell
git clone https://github.com/labex-labs/git-playground.git
```

2. 进入仓库目录，配置 Git 提交时使用的用户名和电子邮箱。

```shell
cd git-playground
git config --global user.name "your-username"
git config --global user.email "your-email"
```

3. 创建并切换到 `one-branch` 分支，删除 `file2.txt`，然后用 "Remove file2" 作为提交消息提交这次修改。

```shell
git checkout -b one-branch
git rm file2.txt
git commit -m "Remove file2"
```

4. 切换回 `master` 分支，再删除 `one-branch` 分支。

```shell
git checkout master
git branch -D one-branch
```

5. 运行 `git fsck --lost-found`，查找丢失的文件和提交。

```shell
git fsck --lost-found
```

6. 检查 `.git/lost-found` 目录，看看是否找回了丢失的文件。

```shell
ls .git/lost-found
```

7. 如果找到了文件，检查其内容，确认是否是你要找的文件。

运行 `ls .git/lost-found` 后会看到以下结果。

```shell
commit
```
