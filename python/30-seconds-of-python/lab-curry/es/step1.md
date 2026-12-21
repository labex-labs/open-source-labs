# Aplicación parcial con functools.partial

Implementa `curry(fn, *args)` con `functools.partial()`. Devuelve un objeto invocable que pase a `fn` primero los argumentos posicionales guardados y después los que reciba en cada llamada.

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
