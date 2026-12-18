# Lösung zu Schritt 2

Schreibe das folgende Programm in `mutint.py`:

```python
# mutint.py

class MutInt:
    __slots__ = ['value']

    def __init__(self, value):
        self.value = value

    def __str__(self):
        return str(self.value)

    def __repr__(self):
        return f'MutInt({self.value!r})'

    def __format__(self, fmt):
        return format(self.value, fmt)
```

Führe das Programm anschließend im Terminal mit diesem Befehl aus:

```bash
python3 -i mutint.py
```

Führe den folgenden Code in der `Python Shell` aus:

```python
>>> a = MutInt(3)
>>> print(a)
3
>>> a
MutInt(3)
>>> f'The value is {a:*^10d}'
The value is ****3*****
>>> a.value = 42
>>> a
MutInt(42)
>>>
```
