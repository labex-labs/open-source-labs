# Solución del paso 1

Escribe el siguiente programa en `mutint.py`:

```python
# mutint.py

class MutInt:
    __slots__ = ['value']

    def __init__(self, value):
        self.value = value
```

Después, ejecuta este programa en tu terminal con el siguiente comando:

```bash
python3 -i mutint.py
```

Ejecuta el siguiente código en `Python Shell`:

```python
>>> a = MutInt(3)
>>> a
<__main__.MutInt object at 0x10e79d408>
>>> a.value
3
>>> a.value = 42
>>> a.value
42
>>> a + 10
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
TypeError: unsupported operand type(s) for +: 'MutInt' and 'int'
>>>
```
