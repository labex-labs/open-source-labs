# ステップ 1 の解答

この課題では、まずコミットが「失われた」状態を作り、次に `git fsck` でそのコミットを見つけます。次の手順で進めます。

1.  `git-playground` リポジトリに移動し、Git に名前とメールアドレスを設定します。

    ```shell
    cd /home/labex/project/git-playground
    git config --global user.name "labex"
    git config --global user.email "labex@labex.io"
    ```

2.  新しいブランチ `one-branch` を作成し、そのブランチに切り替えます。

    ```shell
    git checkout -b one-branch
    ```

3.  新しいブランチで `file2.txt` を削除し、その変更をコミットします。これで新しいコミットオブジェクトが作成されます。

    ```shell
    git rm file2.txt
    git commit -m "Remove file2"
    ```

4.  `master` ブランチに戻ります。

    ```shell
    git checkout master
    ```

5.  `one-branch` ブランチを削除します。`file2.txt` を削除したコミットを指していたのは、このブランチだけです。そのため、コミットは「失われた」状態、つまりダングリングコミットになります。

    ```shell
    git branch -D one-branch
    ```

6.  `git fsck --lost-found` を実行します。このコマンドは、先ほどのコミットのようなダングリングオブジェクトを探し、`.git/lost-found` ディレクトリに記録します。

    ```shell
    git fsck --lost-found
    ```

7.  最後に `.git/lost-found` ディレクトリの中身を一覧表示し、失われたコミットが見つかったことを確認します。`commit` ディレクトリが表示されるはずです。

    ```shell
    ls .git/lost-found
    ```
