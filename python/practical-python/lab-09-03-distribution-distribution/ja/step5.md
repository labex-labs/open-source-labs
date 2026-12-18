# インストールされたモジュールを確認する

この手順では、ソースツリーの外からインストール済みのコピーを確認します。ソースツリー内から実行すると、Python がローカルのフォルダーを先に見つける可能性があります。

```bash
cd ~/project
~/project/porty-env/bin/python -c "import porty.stock; print(porty.stock.__file__)"
```

`porty-env` の下にあり、末尾が `porty/stock.py` となるパスが表示されることを確認してください。この例は純粋な Python だけを使います。追加の依存関係やコンパイル済み拡張機能には、別のビルドツールが必要になる場合があります。
