# Solution de l’étape 2

Ajoutez ces déclarations aux modules existants sans modifier leurs implémentations.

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

Réexportez les noms depuis le fichier d’initialisation du package.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```
