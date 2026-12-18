# Lösung zu Schritt 1

Schreibe das folgende Programm in `mutint.py`:

```python
# mutint.py

class MutInt:
    __slots__ = ['value']

    def __init__(self, value):
        self.value = value
```

Führe das Programm anschließend im Terminal mit diesem Befehl aus:

```bash
python3 -i mutint.py
```

Führe den folgenden Code in der `Python Shell` aus:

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
