# 履歴を書き換えた後にリモートブランチを更新する

このステップでは、隔離された練習用リモート上の最後のコミットを置き換えます。この手順は、履歴の書き換えについて合意済みの非公開ブランチでのみ使ってください。共有履歴には、追加の修正コミットを使う方法が適しています。

## 想定するリモート先端を確認する

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

リモートが `../remote.git`、現在のブランチが `master` で、ファイル変更が表示されないことを確認します。いずれかが異なる場合は中止してください。この演習ではホスティングサービスのアカウントを使いません。

```bash
git fetch origin
expected=$(git rev-parse origin/master)
git --no-pager log -1 --oneline "$expected"
git branch before-amend
```

最新のコミットメッセージが `Added file2.txt` であることを確認します。このターミナルを開いたままにしてください。変数 `expected` には、確認した正確なコミット ID が保存されています。

## コミットメッセージを書き換える

```bash
git commit --amend -qm "Update file2.txt"
git --no-pager log --oneline --left-right origin/master...master
git --no-pager diff origin/master master
```

左右に異なるコミットが1つずつ表示され、ファイル差分がないはずです。通常の push では、この non-fast-forward 更新は拒否されます。

## lease を使って push する

この lease は、リモートブランチが確認済みの ID にとどまっていることを要求します。失敗した場合は中止し、他の変更を調べてください。拒否を回避するために想定値を差し替えたり、強制 push したりしないでください。

```bash
git push --force-with-lease=refs/heads/master:"$expected" origin HEAD:refs/heads/master
git --git-dir=../remote.git --no-pager log -1 --oneline master
git --no-pager log -1 --oneline before-amend
```

リモートには `Update file2.txt`、バックアップには `Added file2.txt` が表示されるはずです。lease は先端が変更されたかを確認しますが、履歴の書き換えが共同作業者に適切かどうかを判断するものではありません。
