# Aplicação parcial com functools.partial

Implemente `curry(fn, *args)` com `functools.partial()`. Retorne um objeto chamável que passe a `fn` primeiro os argumentos posicionais armazenados e depois os argumentos recebidos em cada chamada.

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
