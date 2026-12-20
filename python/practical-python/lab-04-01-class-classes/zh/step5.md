# 实例方法

实例方法是应用于对象实例的函数。

```python
class Player:
    def __init__(self, x, y):
        self.x = x
        self.y = y
        self.health = 100

    def move(self, dx, dy):
        self.x += dx
        self.y += dy
```

对象本身总是作为第一个参数传递。

```python
a = Player(2, 3)
a.move(1, 2)  # self is a, dx is 1, and dy is 2
print(a.x, a.y)  # 3 5
```

按照惯例，实例被称为 `self`。然而，实际使用的名称并不重要。对象总是作为第一个参数传递。将这个参数称为 `self` 只是 Python 的编程风格。
