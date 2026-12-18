# Controlling Exported Symbols with `__all__`

In this step, you will define the public names of three modules and re-export them from the package.

## What is `__all__`?

When a module defines `__all__`, a wildcard import uses the names in that list. It does not prevent other names from being imported explicitly.

## Modifying Each Submodule

In the WebIDE, add one declaration near the top of each existing file. Preserve its imports and definitions. In `structly/structure.py`, export the base class.

```python
__all__ = ['Structure']
```

In `structly/reader.py`, export the two reader functions defined in this file. Listing a nonexistent name would break a wildcard import.

```python
__all__ = ['read_csv_as_instances', 'read_csv_as_dicts']
```

In `structly/tableformat.py`, export the factory and the printing function.

```python
__all__ = ['create_formatter', 'print_table']
```

## Unified Imports in `__init__.py`

Save the following in `structly/__init__.py`. The leading dot refers to a module inside this package.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```

## Testing Our Changes

Create `~/project/test_structly.py` with the following code.

```python
# A simple test to verify our imports work correctly

from structly import Structure
from structly import read_csv_as_instances
from structly import create_formatter, print_table

print("Successfully imported all required symbols!")
```

Run the test in the terminal.

```bash
cd ~/project
python3 test_structly.py
```

Expect `Successfully imported all required symbols!`. If a name is missing, compare the declarations with the function names in the supplied files.
