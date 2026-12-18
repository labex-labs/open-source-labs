# 수학 연산 추가

현재 `MutInt` 클래스는 덧셈과 같은 수학 연산을 지원하지 않습니다. Python 에서 사용자 정의 클래스에 대해 이러한 연산을 활성화하려면 특수 메서드를 구현해야 합니다. 이러한 특수 메서드는 이중 밑줄로 둘러싸여 있기 때문에 "매직 메서드" 또는 "던더 메서드 (dunder methods)"라고도 합니다. 산술 연산에 대한 관련 특수 메서드를 구현하여 덧셈 기능을 추가해 보겠습니다.

1. WebIDE 에서 `mutint.py`를 열고 다음 코드로 업데이트합니다.

```python
# mutint.py

class MutInt:
    """
    A mutable integer class that allows its value to be modified after creation.
    """
    __slots__ = ['value']

    def __init__(self, value):
        """Initialize with an integer value."""
        self.value = value

    def __str__(self):
        """Return a string representation for printing."""
        return str(self.value)

    def __repr__(self):
        """Return a developer-friendly string representation."""
        return f'MutInt({self.value!r})'

    def __format__(self, fmt):
        """Support string formatting with format specifications."""
        return format(self.value, fmt)

    def __add__(self, other):
        """Handle addition: self + other."""
        if isinstance(other, MutInt):
            return MutInt(self.value + other.value)
        elif isinstance(other, int):
            return MutInt(self.value + other)
        else:
            return NotImplemented

    def __radd__(self, other):
        """Handle reversed addition: other + self."""
        # For commutative operations like +, we can reuse __add__
        return self.__add__(other)

    def __iadd__(self, other):
        """Handle in-place addition: self += other."""
        if isinstance(other, MutInt):
            self.value += other.value
            return self
        elif isinstance(other, int):
            self.value += other
            return self
        else:
            return NotImplemented
```

`MutInt` 클래스에 세 가지 새로운 메서드를 추가했습니다.

- `__add__()`: 이 메서드는 `+` 연산자가 `MutInt` 객체의 왼쪽에 사용될 때 호출됩니다. 이 메서드 내부에서 먼저 `other` 피연산자가 `MutInt` 또는 `int`의 인스턴스인지 확인합니다. 그렇다면 덧셈을 수행하고 결과로 새 `MutInt` 객체를 반환합니다. `other` 피연산자가 다른 것이면 `NotImplemented`를 반환합니다. 이렇게 하면 Python 이 다른 메서드를 시도하거나 `TypeError`를 발생시킵니다.
- `__radd__()`: 이 메서드는 `+` 연산자가 `MutInt` 객체의 오른쪽에 사용될 때 호출됩니다. 덧셈은 교환 연산 (즉, `a + b`는 `b + a`와 동일) 이므로 `__add__` 메서드를 간단히 재사용할 수 있습니다.
- `__iadd__()`: 이 메서드는 `+=` 연산자가 `MutInt` 객체에 사용될 때 호출됩니다. 새 객체를 생성하는 대신 기존 `MutInt` 객체를 수정하고 반환합니다.

2. 이러한 새 메서드를 테스트하기 위해 `test_math_ops.py`라는 새 테스트 파일을 생성합니다.

```python
# test_math_ops.py

from mutint import MutInt

# Create MutInt objects
a = MutInt(3)
b = MutInt(5)

# Test regular addition
c = a + b
print(f"a + b = {c}")

# Test addition with int
d = a + 10
print(f"a + 10 = {d}")

# Test reversed addition
e = 7 + a
print(f"7 + a = {e}")

# Test in-place addition
print(f"Before a += 5: a = {a}")
a += 5
print(f"After a += 5: a = {a}")

# Test in-place addition with reference sharing
f = a  # f and a point to the same object
print(f"Before a += 10: a = {a}, f = {f}")
a += 10
print(f"After a += 10: a = {a}, f = {f}")

# Test unsupported operation
try:
    result = a + 3.5  # Adding a float is not supported
    print(f"a + 3.5 = {result}")
except TypeError as e:
    print(f"Error when adding float: {e}")
```

이 테스트 파일에서는 먼저 `MutInt` 클래스를 가져옵니다. 그런 다음 몇 개의 `MutInt` 객체를 생성하고 다양한 유형의 덧셈 연산을 수행합니다. 또한 제자리 덧셈과 지원되지 않는 연산 (float 추가) 을 시도하는 경우를 테스트합니다.

3. 테스트 스크립트를 실행합니다.

```bash
python3 /home/labex/project/test_math_ops.py
```

다음과 유사한 출력을 볼 수 있습니다.

```
a + b = MutInt(8)
a + 10 = MutInt(13)
7 + a = MutInt(10)
Before a += 5: a = MutInt(3)
After a += 5: a = MutInt(8)
Before a += 10: a = MutInt(8), f = MutInt(8)
After a += 10: a = MutInt(18), f = MutInt(18)
Error when adding float: unsupported operand type(s) for +: 'MutInt' and 'float'
```

이제 `MutInt` 클래스는 기본 덧셈 연산을 지원합니다. `+=`를 사용했을 때 `a`와 `f`가 모두 업데이트되었음을 확인하십시오. 이는 `a += 10`이 새 객체를 생성하는 대신 기존 객체를 수정했음을 보여줍니다.

가변 객체 (mutable objects) 를 사용한 이 동작은 Python 의 내장 가변 유형 (mutable types) 인 리스트와 유사합니다. 예를 들어:

```python
a = [1, 2, 3]
b = a
a += [4, 5]  # Both a and b are updated
```

반대로, 튜플과 같은 불변 유형 (immutable types) 의 경우 `+=`는 새 객체를 생성합니다.

```python
c = (1, 2, 3)
d = c
c += (4, 5)  # c is a new object, d still points to the old one
```
