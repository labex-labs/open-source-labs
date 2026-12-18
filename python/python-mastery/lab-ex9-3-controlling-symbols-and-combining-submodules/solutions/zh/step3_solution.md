# 第 3 步解答

保留 `structly/__init__.py` 中的相对导入，并声明包应导出的五个名称。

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

在 `~/project` 中运行 `python3 test_import_all.py`。四项符号检查都应输出 `True`。
