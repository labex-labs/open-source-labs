# Solução da etapa 3

Mantenha as importações relativas em `structly/__init__.py` e declare os cinco nomes que o pacote deve exportar.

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

Execute `python3 test_import_all.py` em `~/project`. Cada uma das quatro verificações de símbolos deve exibir `True`.
