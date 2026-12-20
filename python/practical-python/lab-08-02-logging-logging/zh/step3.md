# 使用日志记录

`logging` 模块可以解决这个问题。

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

`logging.getLogger(__name__)` 返回当前模块的日志记录器。转换失败时，`log.warning` 指出出错的行，`log.debug` 记录具体原因，解析器随后继续处理下一行。
