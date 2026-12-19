# ブランチをマージしてマージコミットを作成する

このステップでは、feature ブランチで1つ変更し、それを `master` にマージします。用意済みのリポジトリにはコミットが1つあります。

## feature を作成する

```bash
cd /home/labex/project/git-playground
git switch -c feature-branch
printf 'New line\n' >> README.md
git add README.md
git commit -qm "Add new line to README.md"
git --no-pager log --oneline --decorate
```

新しいコミットに `feature-branch` が表示されることを確認してください。`master` は引き続きその親を指しています。通常のマージでは、`master` を feature の先端へ直接進めることができます。これを fast-forward と呼びます。

## マージコミットを作成する

```bash
git switch master
git merge --no-ff feature-branch -m "Merge feature-branch"
git --no-pager log --graph --oneline --decorate
git --no-pager show -s --format='%P' HEAD
cat README.md
```

`--no-ff` オプションを使うと、fast-forward が可能な場合でもマージコミットを作成します。1行に2つの親 ID が表示されることを確認してください。1つ目は以前の `master` の先端、2つ目は `feature-branch` の先端です。ファイルの最終行は `New line` です。

```bash
git --no-pager diff HEAD^1 HEAD -- README.md
git --no-pager diff HEAD^2 HEAD -- README.md
```

最初の diff には追加行が表示されます。マージ後のファイルは feature の版と一致するため、2つ目の diff は空になるはずです。
