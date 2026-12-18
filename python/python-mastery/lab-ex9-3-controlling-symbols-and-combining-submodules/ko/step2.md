# `__all__`로 내보내는 심볼 제어

이 단계에서는 세 모듈의 공개 이름을 정의하고 패키지에서 다시 내보냅니다.

## `__all__`이란?

모듈에 `__all__`이 정의되어 있으면 와일드카드 가져오기는 그 목록에 있는 이름을 사용합니다. 다른 이름을 명시적으로 가져오는 것은 막지 않습니다.

## 각 하위 모듈 수정

WebIDE에서 기존 파일 각각의 상단 근처에 선언 하나를 추가하세요. 기존 import와 정의는 그대로 유지합니다. `structly/structure.py`에서는 기본 클래스를 내보냅니다.

```python
__all__ = ['Structure']
```

`structly/reader.py`에서는 이 파일에 정의된 두 읽기 함수를 내보냅니다. 존재하지 않는 이름을 적으면 와일드카드 가져오기가 실패합니다.

```python
__all__ = ['read_csv_as_instances', 'read_csv_as_dicts']
```

`structly/tableformat.py`에서는 팩터리 함수와 출력 함수를 내보냅니다.

```python
__all__ = ['create_formatter', 'print_table']
```

## `__init__.py`에서 가져오기 통합

다음 내용을 `structly/__init__.py`에 저장하세요. 맨 앞의 점은 이 패키지 안의 모듈을 가리킵니다.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```

## 변경 사항 테스트

다음 코드로 `~/project/test_structly.py`를 만드세요.

```python
# A simple test to verify our imports work correctly

from structly import Structure
from structly import read_csv_as_instances
from structly import create_formatter, print_table

print("Successfully imported all required symbols!")
```

터미널에서 테스트를 실행하세요.

```bash
cd ~/project
python3 test_structly.py
```

`Successfully imported all required symbols!`가 표시되어야 합니다. 이름이 빠졌다면 선언과 제공된 파일의 함수 이름을 비교하세요.
