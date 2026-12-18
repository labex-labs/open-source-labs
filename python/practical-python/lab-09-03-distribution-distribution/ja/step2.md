# MANIFEST.in を作成する

この手順では、ソースアーカイブに 2 つの CSV ファイルを含めます。`~/project/porty-app` で `setup.py` の隣に `MANIFEST.in` を作成し、次の行を保存します。

```text
include *.csv
```

このパターンは、プロジェクトのルートにある CSV ファイルをソース配布物に含めます。CSV ファイルをインポート可能な Python モジュールとしてインストールするものではありません。
