# 3단계 해답

`structly/__init__.py`의 상대 가져오기는 그대로 두고 패키지에서 내보낼 다섯 이름을 선언합니다.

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

`~/project`에서 `python3 test_import_all.py`를 실행하세요. 네 심볼 확인 결과가 각각 `True`여야 합니다.
