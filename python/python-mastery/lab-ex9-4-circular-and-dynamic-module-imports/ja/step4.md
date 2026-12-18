# 動的インポートを使う

この手順では、要求されたときにだけフォーマッターモジュールを読み込みます。`structly/tableformat/formatter.py` で `TableFormatter` の下にある 3 つのインポートを削除します。登録処理とミックスインはそのままにします。ファクトリーを変更する前に保存してテストしてください。

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text')"
```

`RuntimeError: Unknown format text` が発生するはずです。フォーマッターサブクラスがまだ作成されていないため、登録辞書は空です。次の関数で `create_formatter` を置き換えます。

```python
def create_formatter(name, column_formats=None, upper_headers=False):
    if name not in ('text', 'csv', 'html'):
        raise ValueError('Unknown format %s' % name)
    if name not in TableFormatter._formats:
        __import__(f'{__package__}.formats.{name}')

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

最初の条件で許可するモジュール名を制限します。対応する名前が登録辞書にない場合、`__import__` がそのモジュールを読み込み、クラス定義によって登録処理が実行されます。保存し、新しいプロセスでキーを確認してください。

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1]); print(sorted(TableFormatter._formats))"
```

呼び出し前は `[]`、続いて株式データの行、最後に `['text']` が表示されることを確認します。最初のリストにすでに名前がある場合は、インポートの残りがないか確認してください。登録辞書を空にしただけでは、`sys.modules` にキャッシュされたモジュールは再読み込みされないため、新しいプロセスでコマンドを実行します。
