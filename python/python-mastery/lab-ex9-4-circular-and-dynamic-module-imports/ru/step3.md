# Реализация регистрации подклассов

На этом шаге замените логику выбора словарём классов форматтеров. Узнайте имя модуля из нового процесса.

```bash
cd ~/project/structly
python3 -c "from tableformat.formats.text import TextTableFormatter; print(TextTableFormatter.__module__); print(TextTableFormatter.__module__.split('.')[-1])"
```

Ожидаются `tableformat.formats.text`, затем `text`. В `structly/tableformat/formatter.py` замените только класс `TableFormatter`. Пока оставьте под ним три импорта.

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

Python вызывает `__init_subclass__` при определении подкласса. Используйте в качестве ключа последнюю часть имени его модуля. Проверка имени модуля исключает временные подклассы, создаваемые миксинами в этом файле.

Замените существующую функцию `create_formatter` этой версией и сохраните файл.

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

Проверьте имена зарегистрированных классов и протестируйте строку таблицы.

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1])"
```

Найдите сначала `['csv', 'html', 'text']`, а затем строку с данными акций. Все три модуля по-прежнему загружаются при запуске, поскольку импорты под базовым классом пока остались.
