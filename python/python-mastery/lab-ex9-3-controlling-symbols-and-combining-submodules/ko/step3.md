# 패키지의 모든 이름 내보내기

이 단계에서는 `structly`에서 `from structly import *`를 실행할 때 제공할 이름을 지정합니다.

Python에서 패키지 구성은 코드를 효율적으로 관리하는 데 중요합니다. 이제 패키지 최상위 수준에서 내보낼 심볼을 정의합니다. 심볼을 내보낸다는 것은 함수, 클래스 또는 변수를 코드의 다른 부분이나 패키지 사용자에게 공개한다는 뜻입니다.

## 패키지에 `__all__` 추가

`from structly import *`를 사용할 때 접근할 심볼을 제어하려면 패키지 초기화 파일인 `__init__.py`에 `__all__` 목록을 추가하세요. 이렇게 하면 `__all__`에 나열한 공개 이름을 지정할 수 있습니다. 패키지의 공개 인터페이스는 `__all__`로 명시합니다. 이 목록은 `__init__.py`에서 정의합니다.

먼저 `__init__.py`를 만들거나 기존 파일을 수정하세요. 파일이 없으면 `touch` 명령으로 만듭니다.

```bash
touch ~/project/structly/__init__.py
```

이제 파일을 열고 내보낼 심볼을 모두 포함하는 `__all__` 목록을 추가하세요. 심볼은 `structure`, `reader`, `tableformat` 모듈에서 가져오는지에 따라 묶입니다.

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

코드를 추가한 뒤 파일을 저장하고 편집기를 종료하세요.

## `import *` 이해하기

대부분의 Python 코드에서는 `from module import *` 패턴을 권장하지 않습니다. 이유는 다음과 같습니다.

- `import *`는 예상하지 못한 심볼을 현재 네임스페이스로 가져와 네임스페이스를 오염시키거나 이름 충돌을 일으킬 수 있습니다.
- `import *`를 사용하면 심볼이 어느 모듈에서 왔는지 분명하지 않아 코드를 이해하고 유지 관리하기 어려워집니다.
- `import *`로 가져온 이름은 로컬 변수나 함수에 가려질 수 있습니다. 이러한 섀도잉은 예상하지 못한 동작을 일으킬 수 있습니다.

다만 다음과 같은 경우에는 `import *`가 적절할 수 있습니다.

- 하나의 단위로 함께 사용하도록 설계된 패키지에서는 필요한 심볼을 한 번에 가져오기가 편리합니다.
- 패키지가 `__all__`로 명확한 인터페이스를 정의하면 내보낼 심볼을 제한해 더 안전하게 사용할 수 있습니다.
- Python REPL(Read-Eval-Print Loop) 같은 대화형 환경에서는 모든 심볼을 한꺼번에 가져오는 것이 편리할 수 있습니다.

## 와일드카드 가져오기 테스트

모든 심볼을 한 번에 가져올 수 있는지 확인하기 위해 테스트 파일을 만듭니다. `touch` 명령으로 파일을 만드세요.

```bash
touch ~/project/test_import_all.py
```

`test_import_all.py`를 열고 다음 내용을 추가하세요. 이 코드는 `structly` 패키지의 모든 심볼을 가져온 다음 중요한 이름을 사용할 수 있는지 확인합니다.

```python
# Test importing everything at once

from structly import *

# Try using the imported symbols
print(f"Structure symbol is available: {Structure is not None}")
print(f"read_csv_as_instances symbol is available: {read_csv_as_instances is not None}")
print(f"create_formatter symbol is available: {create_formatter is not None}")
print(f"print_table symbol is available: {print_table is not None}")

print("All symbols successfully imported!")
```

파일을 저장하고 편집기를 종료하세요. `cd` 명령으로 프로젝트 디렉터리로 이동한 다음 Python 스크립트를 실행합니다.

```bash
cd ~/project
python3 test_import_all.py
```

구성이 올바르면 모든 심볼을 성공적으로 가져왔다는 확인 메시지가 표시됩니다.
