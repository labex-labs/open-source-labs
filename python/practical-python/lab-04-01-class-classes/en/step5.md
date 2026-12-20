# Instance Methods

Instance methods are functions applied to instances of an object.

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

The object itself is always passed as first argument.

```python
a = Player(2, 3)
a.move(1, 2)  # self is a, dx is 1, and dy is 2
print(a.x, a.y)  # 3 5
```

By convention, the instance is called `self`. However, the actual name used is unimportant. The object is always passed as the first argument. It is merely Python programming style to call this argument `self`.
