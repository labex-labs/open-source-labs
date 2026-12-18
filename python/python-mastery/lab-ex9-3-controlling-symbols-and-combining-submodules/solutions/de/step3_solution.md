# Lösung zu Schritt 3

Lass die relativen Importe in `structly/__init__.py` bestehen und deklariere die fünf Namen, die das Paket exportieren soll.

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

Führe `python3 test_import_all.py` in `~/project` aus. Jede der vier Namensprüfungen sollte `True` ausgeben.
