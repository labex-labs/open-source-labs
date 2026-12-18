# ステップ 2 の解答

```python
# structly/structure.py
__all__ = ['Structure']
```

既存モジュールに次の宣言を追加します。

```python
# structly/reader.py
__all__ = ['read_csv_as_instances', 'read_csv_as_dicts']
```

`structly/reader.py` では、ファイル内に実在する 2 つの読み込み関数だけを公開します。

```python
# structly/tableformat.py
__all__ = ['create_formatter', 'print_table']
```

`structly/tableformat.py` では、次の 2 つの関数を公開します。

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```

パッケージ初期化ファイルから名前を再エクスポートします。
