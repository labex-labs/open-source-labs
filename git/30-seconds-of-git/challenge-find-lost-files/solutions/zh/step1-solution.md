# 第 1 步参考答案

要完成这个挑战，先创建一个会“丢失”的提交，再用 `git fsck` 找到它。具体操作如下。

1.  进入 `git-playground` 仓库，配置 Git 提交时使用的用户名和电子邮箱。

    ```shell
    cd /home/labex/project/git-playground
    git config --global user.name "labex"
    git config --global user.email "labex@labex.io"
    ```

2.  创建并切换到新分支 `one-branch`。

    ```shell
    git checkout -b one-branch
    ```

3.  在新分支上删除 `file2.txt`，然后提交这次修改。Git 会创建一个新的提交对象。

    ```shell
    git rm file2.txt
    git commit -m "Remove file2"
    ```

4.  切换回 `master` 分支。

    ```shell
    git checkout master
    ```

5.  删除 `one-branch` 分支。只有这个分支指向删除 `file2.txt` 的那次提交。删除分支后，这个提交就“丢失”了，成了悬空提交。

    ```shell
    git branch -D one-branch
    ```

6.  运行 `git fsck --lost-found`。这条命令会查找悬空对象，包括刚才丢失的提交，并将相关记录写入 `.git/lost-found` 目录。

    ```shell
    git fsck --lost-found
    ```

7.  最后，列出 `.git/lost-found` 目录的内容，确认找到了丢失的提交。你应该能看到 `commit` 目录。

    ```shell
    ls .git/lost-found
    ```
