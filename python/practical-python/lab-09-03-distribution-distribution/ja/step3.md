# ソース配布物を作成する

この手順では、Lab の Python 3 インタープリターを使ってソースアーカイブをビルドし、含まれるファイルを確認します。

```bash
cd ~/project/porty-app
python3 setup.py sdist
tar -tzf dist/porty-0.0.1.tar.gz
```

`porty-0.0.1` を先頭とするパスの下に `portfolio.csv`、`prices.csv`、`setup.py`、`porty/stock.py` があることを確認します。CSV ファイルが見つからない場合は、配置場所と `MANIFEST.in` の綴りを確認してから再ビルドしてください。
