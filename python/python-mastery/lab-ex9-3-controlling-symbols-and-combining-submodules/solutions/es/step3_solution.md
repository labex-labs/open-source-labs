# Solución del paso 3

Conserva las importaciones relativas en `structly/__init__.py` y declara los cinco nombres que debe exportar el paquete.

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

Ejecuta `python3 test_import_all.py` desde `~/project`. Las comprobaciones de los cuatro símbolos deben mostrar `True`.
