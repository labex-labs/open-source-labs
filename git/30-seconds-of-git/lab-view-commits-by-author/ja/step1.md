# 作者でコミットを表示する

このステップでは、Hang による2つのコミットを見つけ、その件名をリポジトリの外に保存します。

```bash
cd /home/labex/project/git-playground
git --no-pager log --format='%an | %cn | %s'
```

フィールドは作者、コミッター、件名の順です。`Hang` が変更を書き、`Practice Author` が記録した2行を探してください。最初のコミットは作者が異なります。

## 作者で絞り込む

```bash
git --no-pager log --author="Hang" --oneline
git --no-pager log --committer="Hang" --oneline
```

最初のコマンドは2行、2つ目は何も返さないはずです。作者フィルターは作者の識別情報に含まれるパターンに一致します。一般的な名前は複数人に一致することがあるため、必要に応じて、より具体的なパターンを使ってください。

## レポートを保存する

```bash
git log --author='<hang@example[.]com>' --format='%s' > ../hang-subjects.txt
cat ../hang-subjects.txt
```

パターン内のピリオドを文字どおりに扱うため、角括弧で囲んでいます。山括弧でメールアドレスだけに一致させています。最新の件名が先に表示されることを確認してください。

```text
Added file2.txt
Added file1.txt
```
