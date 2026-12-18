# 1단계 해답

다음 프로그램을 `mutint.py`에 작성합니다.

```python
# mutint.py

class MutInt:
    __slots__ = ['value']

    def __init__(self, value):
        self.value = value
```


터미널에서 다음 명령으로 프로그램을 실행합니다.

```bash
python3 -i mutint.py
```


`Python Shell`에서 다음 코드를 실행합니다.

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
