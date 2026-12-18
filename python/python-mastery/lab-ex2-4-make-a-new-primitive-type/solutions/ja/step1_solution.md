# ステップ 1 の解答

次のプログラムを `mutint.py` に記述します。

```python
# mutint.py

class MutInt:
    __slots__ = ['value']

    def __init__(self, value):
        self.value = value
```

続いて、ターミナルで次のコマンドを実行します。

```bash
python3 -i mutint.py
```

`Python Shell` で次のコードを実行します。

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
