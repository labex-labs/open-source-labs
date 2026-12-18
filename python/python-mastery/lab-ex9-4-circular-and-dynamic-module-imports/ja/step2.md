# 循環インポートを調べる

この手順では、循環インポートを再現して、動作する状態に戻します。次のコマンドは `~/project/structly` 内で実行してください。外側のパッケージやポートフォリオデータファイルの影響を受けずにテストできるよう、`tableformat` パッケージを直接インポートします。

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

`IBM`、`50`、`91.1` を含む 1 行が表示されることを確認します。WebIDE で `structly/tableformat/formatter.py` を開きます。次の 3 行を `abc` からのインポートのすぐ下へ移動してください。元の位置から削除して、ファイルを保存します。

```python
from .formats.text import TextTableFormatter
from .formats.csv import CSVTableFormatter
from .formats.html import HTMLTableFormatter
```

新しいインタープリターでテストを繰り返します。

```bash
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

`TableFormatter` と部分的に初期化されたモジュールに言及する `ImportError` が発生するはずです。Python には `formatter.py` のモジュールオブジェクトがすでにありますが、`text.py` がインポートしようとした時点では、クラス定義まで実行されていません。

3 行を `TableFormatter` クラス全体の下、`class ColumnFormatMixin` の上に戻します。保存して同じコマンドを実行してください。株式データの行が再び表示されたら次に進みます。
