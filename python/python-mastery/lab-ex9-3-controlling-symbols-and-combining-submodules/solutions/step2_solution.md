# Step 2 Solution

Add these declarations to the existing modules, leaving their implementations in place.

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

Re-export the names from the package initializer.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```
