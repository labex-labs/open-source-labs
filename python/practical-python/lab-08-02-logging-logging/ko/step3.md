# 로깅 사용하기

`logging` 모듈은 이 문제를 해결할 수 있습니다.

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

`logging.getLogger(__name__)`은 이 모듈의 로거를 반환합니다. 변환에 실패하면 `log.warning`이 해당 줄을 표시하고 `log.debug`가 원인을 기록합니다. 파서는 다음 줄을 계속 처리합니다.
