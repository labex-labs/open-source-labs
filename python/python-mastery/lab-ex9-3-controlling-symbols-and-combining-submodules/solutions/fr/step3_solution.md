# Solution de l’étape 3

Conservez les importations relatives dans `structly/__init__.py` et déclarez les cinq noms que le package doit exporter.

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

Exécutez `python3 test_import_all.py` depuis `~/project`. Chacune des quatre vérifications de symboles doit afficher `True`.
