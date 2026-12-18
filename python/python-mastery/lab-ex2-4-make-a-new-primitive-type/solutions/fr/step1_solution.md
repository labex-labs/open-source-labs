# Solution de l’étape 1

Écrivez le programme suivant dans `mutint.py` :

```python
# mutint.py

class MutInt:
    __slots__ = ['value']

    def __init__(self, value):
        self.value = value
```

Lancez-le ensuite dans le terminal avec la commande suivante :

```bash
python3 -i mutint.py
```

Dans le `Python Shell`, exécutez le code ci-dessous :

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
