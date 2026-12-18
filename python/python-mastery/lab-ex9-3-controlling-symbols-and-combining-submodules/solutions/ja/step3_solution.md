# ステップ 3 の解答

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

`structly/__init__.py` の相対インポートはそのままにし、パッケージが公開する 5 つの名前を宣言します。
