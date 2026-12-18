# Lösung zu Schritt 2

Füge diese Deklarationen in die vorhandenen Module ein. Lass deren Implementierungen bestehen.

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

Exportiere die Namen erneut aus dem Paket-Initializer.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```
