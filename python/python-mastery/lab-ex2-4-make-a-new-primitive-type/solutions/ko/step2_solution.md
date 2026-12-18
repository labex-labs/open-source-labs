# 2단계 해답

다음 프로그램을 `mutint.py`에 작성합니다.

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


터미널에서 다음 명령으로 프로그램을 실행합니다.

```bash
python3 -i mutint.py
```


`Python Shell`에서 다음 코드를 실행합니다.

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
