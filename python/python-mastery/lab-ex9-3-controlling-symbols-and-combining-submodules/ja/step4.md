# コードを整理するためにモジュールを分割する

この手順では、呼び出し側のインポートパスを変えずに、フォーマット用モジュールをパッケージにします。

Python プロジェクトが大きくなると、1 つのモジュールファイルに関連する複数のコンポーネントが集まり、ファイルが大きくなることがあります。その場合、モジュールをサブモジュールを持つパッケージに分割すると、コードを整理しやすく、保守性と拡張性も高められます。

## 現在の構成を確認する

`tableformat.py` は大きなモジュールの例です。異なる形式でデータを整える複数のフォーマッタークラスを含みます。

- `TableFormatter`（基底クラス）は、他のフォーマッターが継承して実装する基本構造とメソッドを定義します。
- `TextTableFormatter` はプレーンテキスト形式で出力します。
- `CSVTableFormatter` は CSV（Comma-Separated Values）形式で出力します。
- `HTMLTableFormatter` は HTML（Hypertext Markup Language）形式で出力します。

各フォーマッター型を別ファイルに分けたパッケージ構成に整理します。

## ステップ 1: モジュールを調べる

テストごとに新しい Python プロセスを使用し、以前インポートしたモジュールが再利用されないようにします。

```bash
cd ~/project/structly
ls tableformat.py
```

## ステップ 2: 新しいパッケージ構成を作る

`tableformat` ディレクトリと、その中の `formats` サブディレクトリを作成します。

```bash
mkdir -p tableformat/formats
```

`mkdir` はディレクトリを作成するコマンドです。`-p` は親ディレクトリも必要に応じて作成します。そのため、まず `tableformat` が作られ、その中に `formats` が作成されます。

## ステップ 3: 元ファイルを移動して名前を変更する

元の `tableformat.py` を新しい構成に移し、`formatter.py` に名前を変えます。

```bash
mv tableformat.py tableformat/formatter.py
```

`mv` はファイルの移動または名前変更に使います。この場合、`tableformat.py` を `tableformat` ディレクトリに移し、`formatter.py` という名前にします。

## ステップ 4: コードを別ファイルに分ける

各フォーマッター用のファイルを作成し、対応するコードを移します。

### 1. 基底フォーマッターのファイルを作る

移動した `tableformat/formatter.py` を開き、内容をすべて次の簡潔な実装に置き換えます。この演習の 3 種類の簡単な出力形式に対応し、元の任意書式用引数は省略しています。

```python
# Base TableFormatter class and utility functions

__all__ = ['TableFormatter', 'print_table', 'create_formatter']

class TableFormatter:
    def headings(self, headers):
        '''
        Emit table headings.
        '''
        raise NotImplementedError()

    def row(self, rowdata):
        '''
        Emit a single row of table data.
        '''
        raise NotImplementedError()

def print_table(objects, columns, formatter):
    '''
    Make a nicely formatted table from a list of objects and attribute names.
    '''
    formatter.headings(columns)
    for obj in objects:
        rowdata = [getattr(obj, name) for name in columns]
        formatter.row(rowdata)

def create_formatter(fmt):
    '''
    Create an appropriate formatter given an output format name.
    '''
    if fmt == 'text':
        from .formats.text import TextTableFormatter
        return TextTableFormatter()
    elif fmt == 'csv':
        from .formats.csv import CSVTableFormatter
        return CSVTableFormatter()
    elif fmt == 'html':
        from .formats.html import HTMLTableFormatter
        return HTMLTableFormatter()
    else:
        raise ValueError(f'Unknown format {fmt}')
```

`__all__` は `from module import *` でインポートするシンボルを指定します。ここでは `TableFormatter`、`print_table`、`create_formatter` だけを公開します。

`TableFormatter` は他のフォーマッターの基底クラスです。サブクラスが実装する `headings` と `row` の 2 つのメソッドを定義します。

`print_table` はオブジェクトのリスト、列名のリスト、フォーマッターを受け取り、書式設定した表を出力するユーティリティ関数です。

`create_formatter` は形式名を受け取り、対応するフォーマッターを返すファクトリー関数です。変更後、ファイルを保存して閉じます。

### 2. テキストフォーマッターを作る

```bash
touch tableformat/formats/text.py
```

このファイルには `TextTableFormatter` クラスだけを追加します。

```python
# Text formatter implementation

__all__ = ['TextTableFormatter']

from ..formatter import TableFormatter

class TextTableFormatter(TableFormatter):
    '''
    Emit a table in plain-text format
    '''
    def headings(self, headers):
        print(' '.join('%10s' % h for h in headers))
        print(('-'*10 + ' ')*len(headers))

    def row(self, rowdata):
        print(' '.join('%10s' % d for d in rowdata))
```

`__all__` はワイルドカードインポートで `TextTableFormatter` だけを公開します。`from ..formatter import TableFormatter` は親ディレクトリの `formatter.py` から基底クラスをインポートします。`TextTableFormatter` はそのクラスを継承し、`headings` と `row` を実装してプレーンテキストを出力します。変更を保存して閉じます。

### 3. CSV フォーマッターを作る

```bash
touch tableformat/formats/csv.py
```

このファイルには `CSVTableFormatter` クラスだけを追加します。

```python
# CSV formatter implementation

__all__ = ['CSVTableFormatter']

from ..formatter import TableFormatter

class CSVTableFormatter(TableFormatter):
    '''
    Output data in CSV format.
    '''
    def headings(self, headers):
        print(','.join(headers))

    def row(self, rowdata):
        print(','.join(str(d) for d in rowdata))
```

前と同じように `__all__` を定義し、`TableFormatter` をインポートして、CSV 形式で出力する `headings` と `row` を実装します。変更を保存して閉じます。

### 4. HTML フォーマッターを作る

```bash
touch tableformat/formats/html.py
```

このファイルには `HTMLTableFormatter` クラスだけを追加します。

```python
# HTML formatter implementation

__all__ = ['HTMLTableFormatter']

from ..formatter import TableFormatter

class HTMLTableFormatter(TableFormatter):
    '''
    Output data in HTML format.
    '''
    def headings(self, headers):
        print('<tr>', end='')
        for h in headers:
            print(f'<th>{h}</th>', end='')
        print('</tr>')

    def row(self, rowdata):
        print('<tr>', end='')
        for d in rowdata:
            print(f'<td>{d}</td>', end='')
        print('</tr>')
```

`__all__` を定義して `TableFormatter` をインポートし、`headings` と `row` で HTML 形式を出力します。変更を保存して閉じます。

## ステップ 5: パッケージ初期化ファイルを作る

Python では `__init__.py` によりディレクトリがパッケージとして扱われます。`tableformat` と `formats` の両方に `__init__.py` を作成します。

### 1. `tableformat` パッケージ用のファイルを作る

```bash
touch tableformat/__init__.py
```

ファイルに次の内容を追加します。

```python
# Re-export the original symbols from tableformat.py
from .formatter import create_formatter, print_table

__all__ = ['create_formatter', 'print_table']
```

この宣言は `create_formatter` と `print_table` をパッケージレベルで公開します。具体的なクラスは、それぞれのモジュール内に置きます。変更を保存して閉じます。

### 2. `formats` パッケージ用のファイルを作る

```bash
touch tableformat/formats/__init__.py
```

このファイルは空のままでも、簡単なドキュメント文字列を追加しても構いません。

```python
'''
Format implementations for different output formats.
'''
```

このドキュメント文字列は `formats` パッケージの機能を簡潔に説明します。変更を保存して閉じます。

## ステップ 6: 新しい構成をテストする

変更が正しく動作するか確認するため、簡単なテストを作成します。

```bash
cd ~/project
touch test_tableformat.py
```

`test_tableformat.py` に次の内容を追加します。

```python
# Test the tableformat package restructuring

from structly import *

# Create formatters of each type
text_fmt = create_formatter('text')
csv_fmt = create_formatter('csv')
html_fmt = create_formatter('html')

# Define some test data
class TestData:
    def __init__(self, name, value):
        self.name = name
        self.value = value

# Create a list of test objects
data = [
    TestData('apple', 10),
    TestData('banana', 20),
    TestData('cherry', 30)
]

# Test text formatter
print("\nText Format:")
print_table(data, ['name', 'value'], text_fmt)

# Test CSV formatter
print("\nCSV Format:")
print_table(data, ['name', 'value'], csv_fmt)

# Test HTML formatter
print("\nHTML Format:")
print_table(data, ['name', 'value'], html_fmt)
```

このテストでは `structly` から必要な関数とクラスをインポートし、各形式のフォーマッターを作成します。テストデータを用意し、各フォーマッターで同じデータを出力します。ファイルを保存して閉じ、テストを実行します。

```bash
python3 test_tableformat.py
```

同じデータがテキスト、CSV、HTML の 3 種類の形式で表示されるはずです。期待した結果が表示されれば、コードの再編成は成功です。

これらの例では固定のサンプル値を使っています。任意のテキストを扱う場合は、CSV の引用符を適切に処理するため CSV writer を使用し、HTML に出力する値はエスケープしてください。
