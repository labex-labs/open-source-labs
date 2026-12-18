# Решение шага 3

Оставьте относительные импорты в `structly/__init__.py` и объявите пять имён, которые должен экспортировать пакет.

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

Запустите `python3 test_import_all.py` в `~/project`. Проверка каждого из четырёх символов должна вывести `True`.
