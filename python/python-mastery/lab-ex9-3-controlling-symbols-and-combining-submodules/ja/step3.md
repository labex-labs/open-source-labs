# パッケージからすべてのシンボルをエクスポートする

この手順では、`structly` からのワイルドカードインポートで利用できる名前を指定します。

Python では、コードを効率よく管理するためにパッケージ構成が重要です。ここでは、パッケージレベルで公開するシンボルを定義します。シンボルをエクスポートすると、関数、クラス、変数などをコードの他の部分やパッケージ利用者が使えるようになります。

## パッケージに `__all__` を追加する

`from structly import *` を使う場合、どのシンボルを利用可能にするか制御できます。そのために、パッケージの `__init__.py` に `__all__` リストを追加します。`__all__` を定義すると、`from structly import *` で利用可能になる名前を正確に指定できます。

まず `__init__.py` ファイルを作成するか、既存のファイルを更新します。ファイルがなければ、`touch` コマンドで作成できます。

```bash
touch ~/project/structly/__init__.py
```

`__init__.py` を開いて `__all__` リストを追加します。この `__all__` リストには公開するシンボルをすべて含めます。シンボルは、それぞれの定義元である `structure`、`reader`、`tableformat` モジュールごとにまとめます。

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *

# Define what symbols are exported when using "from structly import *"
__all__ = ['Structure',  # from structure
           'read_csv_as_instances', 'read_csv_as_dicts',  # from reader
           'create_formatter', 'print_table']  # from tableformat
```

コードを追加したらファイルを保存し、エディターを終了します。

## `import *` について

`from module import *` は、ほとんどの Python コードでは一般に推奨されません。理由は次のとおりです。

- 名前空間に予期しないシンボルが入り、名前の衝突を起こす可能性があります。
- `import *` を使うと、シンボルがどのモジュールに由来するか分かりにくくなり、理解や保守が難しくなります。
- シャドーイングが起きることがあります。ローカルの変数や関数が別モジュールの同名のものを隠すと、予期しない動作につながります。

一方、`import *` が適切な場合もあります。

- まとまりとして利用するよう設計されたパッケージでは、`import *` によって必要なシンボルをまとめて利用できます。
- `__all__` で明確なインターフェースを定義しているパッケージでは、`import *` で公開される名前を制御できます。
- Python REPL（Read-Eval-Print Loop）のような対話環境では、一度にすべてをインポートすると便利な場合があります。

## `import *` を使ったテスト

すべてのシンボルを一度にインポートできるか確認するため、別のテストファイルを作ります。`touch` でファイルを作成します。

```bash
touch ~/project/test_import_all.py
```

`test_import_all.py` を開き、次の内容を追加します。このコードは `structly` からすべてをインポートし、重要なシンボルが利用できるかを確認します。

```python
# Test importing everything at once

from structly import *

# Try using the imported symbols
print(f"Structure symbol is available: {Structure is not None}")
print(f"read_csv_as_instances symbol is available: {read_csv_as_instances is not None}")
print(f"create_formatter symbol is available: {create_formatter is not None}")
print(f"print_table symbol is available: {print_table is not None}")

print("All symbols successfully imported!")
```

ファイルを保存してエディターを終了します。`cd` でプロジェクトディレクトリに移動してから、テストを実行します。

```bash
cd ~/project
python3 test_import_all.py
```

正しく設定されていれば、すべてのシンボルがインポートできたことを確認できます。
