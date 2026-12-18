# Исследование циклических импортов

На этом шаге воспроизведите циклический импорт, а затем восстановите рабочее состояние. Выполняйте команды в `~/project/structly`. Импортируйте пакет `tableformat` напрямую, чтобы проверить его отдельно от внешнего пакета и файла с данными портфеля.

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

Ожидается одна строка с `IBM`, `50` и `91.1`. В WebIDE откройте `structly/tableformat/formatter.py`. Переместите эти три строки сразу под импорт из `abc`. Удалите их из прежнего места и сохраните файл.

```python
from .formats.text import TextTableFormatter
from .formats.csv import CSVTableFormatter
from .formats.html import HTMLTableFormatter
```

Запустите проверку в новом интерпретаторе, повторив команду.

```bash
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

Ожидается `ImportError` с упоминанием `TableFormatter` и частично инициализированного модуля. Python уже создал объект модуля для `formatter.py`, но выполнение ещё не дошло до определения класса, когда `text.py` пытается его импортировать.

Переместите все три строки обратно — после полного определения класса `TableFormatter` и перед `class ColumnFormatMixin`. Сохраните файл и снова выполните ту же команду. Продолжайте, когда исходная строка с данными акций появится снова.
