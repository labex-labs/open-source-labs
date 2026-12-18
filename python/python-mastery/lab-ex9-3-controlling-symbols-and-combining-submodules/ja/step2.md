# `__all__` で公開するシンボルを制御する

この手順では、3 つのモジュールの公開名を定義し、パッケージから再エクスポートします。

## `__all__` とは

モジュールで `__all__` を定義すると、ワイルドカードインポートではそのリスト内の名前が使われます。一方、他の名前を明示的にインポートすることは禁止されません。

## 各サブモジュールを変更する

WebIDE で既存ファイルをそれぞれ開き、ファイル上部に宣言を 1 つ追加します。既存のインポートと定義は残してください。`structly/structure.py` では基底クラスを公開します。

```python
__all__ = ['Structure']
```

`structly/reader.py` では、このファイルで定義されている 2 つの読み込み関数を公開します。存在しない名前を指定すると、ワイルドカードインポートが失敗します。

```python
__all__ = ['read_csv_as_instances', 'read_csv_as_dicts']
```

`structly/tableformat.py` では、ファクトリー関数と出力関数を公開します。

```python
__all__ = ['create_formatter', 'print_table']
```

## `__init__.py` からまとめてインポートする

次の内容を `structly/__init__.py` に保存します。先頭のドットは、このパッケージ内のモジュールを指します。

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```

## 変更をテストする

次のコードで `~/project/test_structly.py` を作成します。

```python
# A simple test to verify our imports work correctly

from structly import Structure
from structly import read_csv_as_instances
from structly import create_formatter, print_table

print("Successfully imported all required symbols!")
```

ターミナルでテストを実行します。

```bash
cd ~/project
python3 test_structly.py
```

`Successfully imported all required symbols!` と表示されることを確認してください。名前が見つからない場合は、各宣言を提供ファイル内の関数名と照らし合わせてください。
