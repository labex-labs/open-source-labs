# Отладчик Python

Вы можете вручную запустить отладчик внутри программы.

```python
def some_function():
    ...
    breakpoint()      # Enter the debugger (Python 3.7+)
    ...
```

Это запускает отладчик при вызове `breakpoint()`.

В более ранних версиях Python вы делали так. Иногда вы можете встретить это в других руководствах по отладке.

```python
import pdb
...
pdb.set_trace()       # Instead of `breakpoint()`
...
```
