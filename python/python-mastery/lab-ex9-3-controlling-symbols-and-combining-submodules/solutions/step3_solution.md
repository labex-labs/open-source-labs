# Step 3 Solution

Keep the relative imports in `structly/__init__.py` and declare the five names the package should export.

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

Run `python3 test_import_all.py` in `~/project`. Each of the four symbol checks should print `True`.
