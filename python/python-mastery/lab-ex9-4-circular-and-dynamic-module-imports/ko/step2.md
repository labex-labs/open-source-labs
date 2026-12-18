# 순환 가져오기 살펴보기

이 단계에서는 순환 가져오기를 재현한 뒤 정상 상태로 되돌립니다. `~/project/structly`에서 다음 명령을 실행하세요. 바깥쪽 패키지와 포트폴리오 데이터 파일의 영향을 받지 않고 독립적으로 시험할 수 있도록 `tableformat` 패키지를 직접 가져옵니다.

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

`IBM`, `50`, `91.1`이 포함된 행 하나가 표시되어야 합니다. WebIDE에서 `structly/tableformat/formatter.py`를 여세요. 이 세 줄을 `abc`에서 가져오는 줄 바로 아래로 옮기고, 원래 위치에서는 삭제한 뒤 파일을 저장하세요.

```python
from .formats.text import TextTableFormatter
from .formats.csv import CSVTableFormatter
from .formats.html import HTMLTableFormatter
```

새 Python 인터프리터에서 같은 시험을 다시 실행하세요.

```bash
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

`TableFormatter`와 초기화가 일부만 된 모듈을 언급하는 `ImportError`가 예상됩니다. `text.py`가 `TableFormatter`를 가져오려는 시점에는 Python이 `formatter.py`의 모듈 객체를 이미 만들었지만 클래스 정의까지 실행하지 않은 상태입니다.

세 줄을 완성된 `TableFormatter` 클래스 바로 아래이자 `class ColumnFormatMixin` 위로 모두 다시 옮기세요. 저장한 다음 같은 명령을 다시 실행하고, 주식 데이터 행이 다시 표시되면 계속하세요.
