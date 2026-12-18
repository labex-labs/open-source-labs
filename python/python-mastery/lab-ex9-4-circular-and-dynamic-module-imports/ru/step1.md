# Понимание проблемы импорта

На этом шаге проследите зависимости пакета Python. В WebIDE откройте терминал и используйте корневой каталог проекта для просмотра файлов. В каталоге `structly` находится пакет `tableformat`.

```bash
cd ~/project
ls structly/tableformat
cat structly/tableformat/formatter.py
cat structly/tableformat/formats/text.py
```

В `formatter.py` найдите `class TableFormatter(ABC)` и три импорта ниже этого класса. Миксины определены в этом же файле. В `formats/text.py` найдите импорт `TableFormatter` из родительского модуля.

```python
from ..formatter import TableFormatter
```

Для определения подкласса текстовому форматтеру сначала нужен базовый класс. Что произойдёт, если родительский модуль попробует загрузить текстовый форматтер до определения этого класса?
