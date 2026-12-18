# 서브클래스 등록 구현

이 단계에서는 포매터 클래스를 선택하는 로직을 사전으로 바꿉니다. 새 프로세스에서 모듈 이름을 확인하세요.

```bash
cd ~/project/structly
python3 -c "from tableformat.formats.text import TextTableFormatter; print(TextTableFormatter.__module__); print(TextTableFormatter.__module__.split('.')[-1])"
```

`tableformat.formats.text` 다음에 `text`가 표시되어야 합니다. `structly/tableformat/formatter.py`에서 `TableFormatter` 클래스만 바꾸세요. 지금은 아래에 있는 세 import를 그대로 둡니다.

```python
class TableFormatter(ABC):
    _formats = {}

    def __init_subclass__(cls):
        super().__init_subclass__()
        name = cls.__module__.split('.')[-1]
        if cls.__module__.startswith(f'{__package__}.formats.'):
            TableFormatter._formats[name] = cls

    @abstractmethod
    def headings(self, headers):
        pass

    @abstractmethod
    def row(self, rowdata):
        pass
```

Python은 서브클래스가 정의될 때 `__init_subclass__`를 호출합니다. 모듈 이름의 마지막 부분을 키로 사용하세요. 모듈 검사 조건은 이 파일의 믹스인이 만드는 임시 서브클래스를 제외합니다.

기존 `create_formatter` 함수를 다음 버전으로 바꾸고 저장하세요.

```python
def create_formatter(name, column_formats=None, upper_headers=False):
    formatter_cls = TableFormatter._formats.get(name)
    if not formatter_cls:
        raise RuntimeError('Unknown format %s' % name)

    if column_formats:
        class formatter_cls(ColumnFormatMixin, formatter_cls):
            formats = column_formats

    if upper_headers:
        class formatter_cls(UpperHeadersMixin, formatter_cls):
            pass

    return formatter_cls()
```

등록된 이름을 확인하고 행 하나를 시험합니다.

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1])"
```

`['csv', 'html', 'text']`와 그 뒤에 표시되는 주식 행을 확인하세요. 기본 클래스 아래의 import가 아직 남아 있으므로 세 모듈 모두 시작할 때 로드됩니다.
