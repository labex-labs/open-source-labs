# 失われたファイルを見つける

`git-playground` リポジトリでプロジェクトの作業中に、いくつかのファイルが見当たらないことに気づきました。いつ削除されたのかも、どうすれば復元できるのかもわかりません。Git を使って、このリポジトリで失われたファイルやコミットを探してください。

1. `git-playground` リポジトリをクローンします。

```shell
git clone https://github.com/labex-labs/git-playground.git
```

2. リポジトリのディレクトリに移動し、Git のコミットに使う名前とメールアドレスを設定します。

```shell
cd git-playground
git config --global user.name "your-username"
git config --global user.email "your-email"
```

3. `one-branch` というブランチを作成して切り替えます。`file2.txt` を削除し、"Remove file2" というメッセージでコミットします。

```shell
git checkout -b one-branch
git rm file2.txt
git commit -m "Remove file2"
```

4. `master` ブランチに戻り、`one-branch` ブランチを削除します。

```shell
git checkout master
git branch -D one-branch
```

5. `git fsck --lost-found` を実行して、失われたファイルやコミットを探します。

```shell
git fsck --lost-found
```

6. `.git/lost-found` ディレクトリを調べ、復元されたファイルがあるか確認します。

```shell
ls .git/lost-found
```

7. ファイルが見つかった場合は内容を確認し、探していたファイルかどうかを判断します。

`ls .git/lost-found` を実行すると、次の結果が表示されます。

```shell
commit
```
