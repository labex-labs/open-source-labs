# Управление экспортируемыми символами с помощью `__all__`

На этом шаге вы зададите публичные имена трёх модулей и повторно экспортируете их из пакета.

## Что такое `__all__`?

Если модуль определяет `__all__`, то при импорте со звёздочкой импортируются имена из этого списка. Это не запрещает явно импортировать другие имена.

## Изменение каждого подмодуля

В WebIDE добавьте по одному объявлению в начало каждого существующего файла, сохранив его импорты и определения. В `structly/structure.py` укажите базовый класс для экспорта.

```python
__all__ = ['Structure']
```

В `structly/reader.py` перечислите две функции чтения, определённые в этом файле. Несуществующее имя нарушит импорт со звёздочкой.

```python
__all__ = ['read_csv_as_instances', 'read_csv_as_dicts']
```

В `structly/tableformat.py` укажите фабричную функцию и функцию вывода таблиц.

```python
__all__ = ['create_formatter', 'print_table']
```

## Объединение импортов в `__init__.py`

Сохраните следующий код в `structly/__init__.py`. Начальная точка обозначает модуль внутри этого же пакета.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```

## Проверка изменений

Создайте файл `~/project/test_structly.py` со следующим кодом.

```python
# A simple test to verify our imports work correctly

from structly import Structure
from structly import read_csv_as_instances
from structly import create_formatter, print_table

print("Successfully imported all required symbols!")
```

Запустите тест в терминале.

```bash
cd ~/project
python3 test_structly.py
```

Ожидаемый вывод — `Successfully imported all required symbols!`. Если какое-либо имя отсутствует, сравните объявления с именами функций в предоставленных файлах.
