# 4단계 해답

정적 포매터 import 세 줄을 삭제하고 등록 훅과 두 믹스인은 유지한 다음, `structly/tableformat/formatter.py`의 팩터리를 바꿉니다.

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

새 Python 프로세스에서 시험하세요. 호출 후에는 `text`만 표시되어야 합니다.

```bash
cd ~/project/structly
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text'); print(sorted(TableFormatter._formats))"
```
