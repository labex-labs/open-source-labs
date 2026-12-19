# インタラクティブな rebase を行う

このステップでは、非公開ブランチ上の最新2つのコミットをまとめます。この書き換えは、用意されたリポジトリ内だけで行ってください。

## 開始状態を確認する

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
git branch before-squash
```

最新の2つのコミットメッセージが `Added file2.txt`、`Added file1.txt` の順であることを確認します。status に変更が表示された場合は中止してください。`before-squash` ブランチには元のコミットが保持されます。

## rebase の計画を立てる

対話コマンド `git rebase -i HEAD~2` は、対象コミットを古い順に表示します。最初の行は `pick` のままにします。2行目のアクションを `squash` に変更し、直前のコミットとまとめます。その後、Git がコミットメッセージのエディターを開きます。

次のコマンドは、この履歴に対して GNU `sed` を使い、2つのエディター操作を実行します。1回だけ実行してください。2行目のアクションを変更し、まとめたコミットメッセージを指定します。

```bash
GIT_SEQUENCE_EDITOR="sed -i '2s/^pick /squash /'" GIT_EDITOR="sed -i -e '1c Added file1.txt and file2.txt' -e '2,\$d'" git rebase -i HEAD~2
```

Git が競合で停止した場合は `git status` で状態を確認します。競合を解決して対象ファイルをステージした後、`git rebase --continue` を使います。進行中の rebase を中止するには `git rebase --abort` を使います。

## 結果を比較する

```bash
git --no-pager log --oneline
git --no-pager show --name-only --format=%s HEAD
git --no-pager diff before-squash HEAD
```

`Start guide` の上に `Added file1.txt and file2.txt` がある、計2つのコミットが表示されるはずです。新しいメッセージの下に両方のファイル名が表示されます。最後のコマンドでは差分がないことを確認します。書き換えるとコミット ID が変わるため、共有ブランチを書き換える前に共同作業者と調整してください。
