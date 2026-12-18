# 동적 가져오기 사용

이 단계에서는 요청이 있을 때만 포매터 모듈을 불러옵니다. `structly/tableformat/formatter.py`에서 `TableFormatter` 아래의 세 import를 삭제하세요. 등록 로직과 믹스인은 그대로 둡니다. 팩터리를 수정하기 전에 저장하고 시험하세요.

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text')"
```

`RuntimeError: Unknown format text`가 예상됩니다. 아직 포매터 서브클래스가 만들어지지 않아 등록 사전이 비어 있기 때문입니다. `create_formatter`를 다음 함수로 바꾸세요.

```python
def create_formatter(name, column_formats=None, upper_headers=False):
    if name not in ('text', 'csv', 'html'):
        raise ValueError('Unknown format %s' % name)
    if name not in TableFormatter._formats:
        __import__(f'{__package__}.formats.{name}')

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

첫 번째 검사는 허용된 모듈 이름만 통과시킵니다. 지원되는 이름이 등록 사전에 없으면 `__import__`가 해당 모듈을 불러오고, 모듈 안의 클래스 정의가 등록을 실행합니다. 새 프로세스에서 키를 확인하고 저장하세요.

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1]); print(sorted(TableFormatter._formats))"
```

호출 전에는 `[]`, 그 다음에는 주식 행, 마지막에는 `['text']`가 표시되어야 합니다. 첫 번째 목록에 이미 이름이 있다면 남아 있는 import를 확인하세요. 등록 사전을 비우는 것만으로는 `sys.modules`에 캐시된 모듈이 다시 로드되지 않으므로 새 프로세스에서 명령을 실행해야 합니다.
