# Использование динамических импортов

На этом шаге загружайте модуль форматтера только по запросу. Удалите три импорта, расположенные под `TableFormatter` в `structly/tableformat/formatter.py`. Оставьте реестр и оба миксина. Сохраните файл и проверьте его, прежде чем менять фабрику.

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text')"
```

Ожидается `RuntimeError: Unknown format text`. Реестр пуст, поскольку ни один подкласс форматтера ещё не был создан. Замените функцию `create_formatter` следующим вариантом.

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

Первая проверка ограничивает допустимые имена модулей. Если поддерживаемый формат отсутствует в реестре, `__import__` загружает соответствующий модуль, а определение его класса вызывает регистрацию. Сохраните файл и проверьте ключи в новом процессе.

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1]); print(sorted(TableFormatter._formats))"
```

Перед вызовом ожидается `[]`, затем строка с данными акций и после вызова `['text']`. Если в первом списке уже есть имена, проверьте, не остались ли статические импорты. Запускайте команду в новом процессе: очистка реестра сама по себе не загружает повторно модули, уже сохранённые в `sys.modules`.
