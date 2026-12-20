# Das Verwenden von Protokollierung

Das `Protokollierungsmodul` kann dies beheben.

```python
# fileparse.py
import logging

log = logging.getLogger(__name__)

def parse(f, types=None, names=None, delimiter=None):
    records = []
    for line in f:
        line = line.strip()
        if not line:
            continue
        try:
            fields = line.split(delimiter)
            if types is not None and len(types) != len(fields):
                raise ValueError("Unexpected field count")
            if names is not None and len(names) != len(fields):
                raise ValueError("Unexpected field count")
            if types is not None:
                fields = [convert(value) for convert, value in zip(types, fields)]
            record = dict(zip(names, fields)) if names is not None else fields
            records.append(record)
        except ValueError as e:
            log.warning("Couldn't parse: %s", line)
            log.debug("Reason: %s", e)
    return records
```

`logging.getLogger(__name__)` liefert den Logger für dieses Modul. Schlägt eine Konvertierung fehl, gibt `log.warning` die betroffene Zeile an und `log.debug` protokolliert den Grund. Der Parser fährt mit der nächsten Zeile fort.
