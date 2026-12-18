# Exploring Circular Imports

In this step, you will reproduce a circular import and restore the working order. Run the following commands inside `~/project/structly`. Import the `tableformat` package directly so you can test it independently of the outer package and the portfolio data file.

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

Expect one row containing `IBM`, `50` and `91.1`. In the WebIDE, open `structly/tableformat/formatter.py`. Move these three lines to just below the import from `abc`. Remove them from their original position and save the file.

```python
from .formats.text import TextTableFormatter
from .formats.csv import CSVTableFormatter
from .formats.html import HTMLTableFormatter
```

Start a fresh interpreter by repeating the test.

```bash
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

Expect an `ImportError` mentioning `TableFormatter` and a partially initialized module. Python already has a module object for `formatter.py`, but execution has not yet reached the class definition when `text.py` tries to import it.

Move all three lines back below the complete `TableFormatter` class and above `class ColumnFormatMixin`. Save and run the same command again. Continue when the stock row reappears.
