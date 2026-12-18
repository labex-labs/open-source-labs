# Solución del paso 2

Agrega estas declaraciones a los módulos existentes y conserva sus implementaciones.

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

Vuelve a exportar los nombres desde el inicializador del paquete.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```
