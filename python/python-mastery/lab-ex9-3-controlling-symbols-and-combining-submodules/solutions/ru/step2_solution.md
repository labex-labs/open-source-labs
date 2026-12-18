# Решение шага 2

Добавьте эти объявления в существующие модули, не меняя их реализации.

```python
# structly/structure.py
__all__ = ['Structure']
```

```python
# structly/reader.py
__all__ = ['read_csv_as_instances', 'read_csv_as_dicts']
```

```python
# structly/tableformat.py
__all__ = ['create_formatter', 'print_table']
```

Повторно экспортируйте имена из инициализатора пакета.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```
