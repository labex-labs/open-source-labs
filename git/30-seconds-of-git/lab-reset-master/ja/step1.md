# リモートに合わせてローカルの master ブランチをリセットする

このステップでは、手元のコミットへの参照を別に残しながら、ローカルの `master` を `origin/master` に合わせます。使い捨てのこのリポジトリ内だけで作業してください。

## 対象を確認する

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

両方のアドレスが `../remote.git` で、ブランチが `master` であることを確認します。ファイルに変更がある場合は中止してください。バックアップブランチが保護するのは、コミット済みの作業だけです。

```bash
git fetch origin
git --no-pager log --oneline origin/master..master
git --no-pager log --oneline master..origin/master
git branch saved-local
```

ローカルブランチには `Keep a local idea` があり、リモート側には `Added file2.txt` と `Added file1.txt` があります。`saved-local` ブランチがローカルの先端を保持します。共有プロジェクトで両方の作業を残す場合は、マージまたは rebase を検討してください。

## 取得したスナップショットに合わせる

ハードリセットは、追跡対象パスのステージ済みおよび未ステージの変更を破棄します。妨げになる未追跡ファイルが削除されることもあります。実行前に、価値のある作業をバックアップしてください。

```bash
git reset --hard origin/master
git rev-list --left-right --count master...origin/master
git status --short
git --no-pager show saved-local:idea.txt
```

2つの件数はいずれも `0` になるはずです。status に変更ファイルが表示されないことも確認します。作業ツリーから `idea.txt` はなくなりますが、最後のコマンドでは保存したコミットの `local idea` が表示されます。push は必要ありませんでした。
