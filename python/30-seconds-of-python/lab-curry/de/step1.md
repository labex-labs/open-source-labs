# Partielle Anwendung mit functools.partial

Implementieren Sie `curry(fn, *args)` mit `functools.partial()`. Geben Sie ein aufrufbares Objekt zurück, das zuerst die gespeicherten Positionsargumente und dann die beim Aufruf übergebenen Argumente an `fn` weiterreicht.

```python
from functools import partial

def curry(fn, *args):
  return partial(fn, *args)
```

```python
add = lambda x, y: x + y
add10 = curry(add, 10)
add10(20) # 30
```
