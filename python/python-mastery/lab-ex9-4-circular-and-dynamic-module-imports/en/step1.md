# Understanding the Import Problem

In this step, you will trace the dependencies of a Python package. In the WebIDE, open the terminal and use the project root to inspect the files. The folder `structly` contains the `tableformat` package.

```bash
cd ~/project
ls structly/tableformat
cat structly/tableformat/formatter.py
cat structly/tableformat/formats/text.py
```

In `formatter.py`, locate `class TableFormatter(ABC)` and the three imports below that class. The mixins are defined in this same file. In `formats/text.py`, look for the import of `TableFormatter` from the parent module.

```python
from ..formatter import TableFormatter
```

The text formatter needs the base class to exist when Python defines the subclass. What happens if the parent module tries to load the text formatter before defining that class?
