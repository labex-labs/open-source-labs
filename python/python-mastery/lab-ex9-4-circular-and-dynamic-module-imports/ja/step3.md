# サブクラス登録を実装する

この手順では、フォーマッタークラスを辞書に登録する方式に置き換えます。まず、新しいプロセスからモジュール名を確認します。

```bash
cd ~/project/structly
python3 -c "from tableformat.formats.text import TextTableFormatter; print(TextTableFormatter.__module__); print(TextTableFormatter.__module__.split('.')[-1])"
```

`tableformat.formats.text` に続いて `text` と表示されることを確認します。次に `structly/tableformat/formatter.py` の `TableFormatter` クラスだけを置き換えます。下にある 3 つのインポートは、今は残してください。

```python
class TableFormatter(ABC):
    _formats = {}

    def __init_subclass__(cls):
        super().__init_subclass__()
        name = cls.__module__.split('.')[-1]
        if cls.__module__.startswith(f'{__package__}.formats.'):
            TableFormatter._formats[name] = cls

    @abstractmethod
    def headings(self, headers):
        pass

    @abstractmethod
    def row(self, rowdata):
        pass
```

サブクラスが定義されると、Python は `__init_subclass__` を呼び出します。モジュール名の最後の要素をキーにします。このモジュール判定により、このファイル内のミックスインが作る一時的なサブクラスは登録されません。

既存の `create_formatter` 関数を次の実装に置き換え、保存します。

```python
def create_formatter(name, column_formats=None, upper_headers=False):
    formatter_cls = TableFormatter._formats.get(name)
    if not formatter_cls:
        raise RuntimeError('Unknown format %s' % name)

    if column_formats:
        class formatter_cls(ColumnFormatMixin, formatter_cls):
            formats = column_formats

    if upper_headers:
        class formatter_cls(UpperHeadersMixin, formatter_cls):
            pass

    return formatter_cls()
```

登録された名前を確認して、1 行をテストします。

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1])"
```

`['csv', 'html', 'text']` に続いて株式データの行が表示されることを確認してください。基底クラスの下にあるインポートがまだ残っているため、3 つのフォーマッターモジュールはすべて起動時に読み込まれます。
