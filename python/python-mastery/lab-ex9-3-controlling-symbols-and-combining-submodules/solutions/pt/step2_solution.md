# Solução da etapa 2

Adicione estas declarações aos módulos existentes, mantendo as implementações como estão.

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

Reexporte os nomes pelo inicializador do pacote.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```
