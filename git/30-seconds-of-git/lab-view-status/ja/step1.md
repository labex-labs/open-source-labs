# 現在の状態を表示する

このステップでは、現在のブランチとファイルの状態を確認し、ステージングによって表示がどう変わるかを見ます。

```bash
cd /home/labex/project/git-playground
git status
git status --short
```

長い形式の出力から `master` を探してください。短い形式では、`README.md` の前に空白と `M` が表示され、`notes.txt` の前に疑問符が2つ表示されるはずです。1列目はインデックスと現在のコミットを比較した状態、2列目は作業ツリーとインデックスを比較した状態を表します。`??` は新しい未追跡パスを示します。

## 2つの列を比較する

追跡対象のファイルだけをステージし、その後、作業コピーに別の行を追加します。

```bash
git add README.md
printf 'local draft\n' >> README.md
git status --short
git --no-pager diff --cached
git --no-pager diff
```

`MM README.md` を探してください。cached diff には `hello,labex` が表示されます。未ステージの diff には `local draft` が表示されます。未追跡ファイルはどちらの diff にも含まれません。

## 現在の状態を保存する

```bash
git status --porcelain=v1 > ../status.txt
cat ../status.txt
```

ファイルはリポジトリの外に保存されるため、自分自身のレポートに項目を追加しません。変更をそのまま残し、2行を確認してください。

```text
MM README.md
?? notes.txt
```
