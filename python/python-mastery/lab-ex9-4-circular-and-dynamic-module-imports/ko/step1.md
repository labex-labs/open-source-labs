# 가져오기 문제 이해

이 단계에서는 Python 패키지의 종속성을 추적합니다. WebIDE에서 터미널을 열고 프로젝트 루트에서 파일을 살펴보세요. `structly` 폴더에는 `tableformat` 패키지가 있습니다.

```bash
cd ~/project
ls structly/tableformat
cat structly/tableformat/formatter.py
cat structly/tableformat/formats/text.py
```

`formatter.py`에서 `class TableFormatter(ABC)`와 그 아래에 있는 세 개의 import를 찾으세요. 믹스인은 같은 파일에 정의되어 있습니다. `formats/text.py`에서는 상위 모듈에서 `TableFormatter`를 가져오는 부분을 찾으세요.

```python
from ..formatter import TableFormatter
```

텍스트 포매터가 서브클래스를 정의하려면 기본 클래스가 먼저 있어야 합니다. 상위 모듈이 `TableFormatter` 클래스를 정의하기 전에 텍스트 포매터를 불러오려고 하면 어떤 일이 생길까요?
