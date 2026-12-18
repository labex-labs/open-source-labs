# 2단계 해답

기존 모듈의 구현은 그대로 두고 다음 선언을 추가합니다.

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

패키지 초기화 파일에서 이름을 다시 내보냅니다.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```
