# fixup コミットを作成する

このステップでは、`file1.txt` を追加した変更に `hello.txt` を加えます。この非公開の練習用履歴だけを使ってください。公開済みコミットを書き換えると、共同作業者に影響することがあります。

## 対象を見つける

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
```

最新のコミットメッセージは `Added file2.txt`、その次は `Added file1.txt`、続いて `Start guide` です。作業ツリーに変更がないことも確認します。対象は現在の `HEAD^` です。別のコミットを作成する前に、その ID を記録します。

```bash
target=$(git rev-parse HEAD^)
git --no-pager show -s --format='%h %s' "$target"
```

表示されたメッセージが `Added file1.txt` の場合に限り、同じターミナルで続けてください。

## fixup を作成する

```bash
printf 'hello,world\n' > hello.txt
git add hello.txt
git commit --fixup="$target"
git --no-pager log -3 --oneline
```

最新のメッセージが `fixup! Added file1.txt` になっているはずです。元のコミットはまだ変更されていません。新しいコミットは、修正をどこに含めるかを示します。

## 修正を対象コミットにまとめる

```bash
git branch before-fixup
GIT_SEQUENCE_EDITOR=true git rebase -i --autosquash "$target^"
git --no-pager log -3 --oneline
git --no-pager show --name-only --format=%s HEAD^
git --no-pager diff before-fixup HEAD
```

rebase は対象コミットの親の後から始まるため、対象コミットも範囲に含まれます。autosquash は fixup を対象コミットの隣へ移動します。シーケンスエディターは提案された計画を変更せずに受け入れます。`Added file1.txt` の下に `file1.txt` と `hello.txt` がまとめられていることを確認します。先端のコミットでは引き続き `file2.txt` が追加されます。統合後もファイル内容が同じなので、最後の diff は空になります。
