# Лучшие практики по отступам

- Используйте пробелы вместо табуляции.
- Используйте 4 пробела на каждый уровень вложенности.
- Используйте текстовый редактор, поддерживающий Python.

Единственное требование Python - это то, чтобы отступы внутри одного блока были одинаковыми. Например, это ошибка:

```python
while num_bills * bill_thickness < sears_height:
    print(day, num_bills, num_bills * bill_thickness)
        day = day + 1 # ERROR
    num_bills = num_bills * 2
```
