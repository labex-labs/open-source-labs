# 类作用域

类有自己的命名空间。在方法内部，直接写 `move` 不会自动引用同一个类的方法。要在当前实例上调用它，请写 `self.move`。

```python
class Player:
    def __init__(self, x, y):
        self.x = x
        self.y = y
        self.health = 100

    def move(self, dx, dy):
        self.x += dx
        self.y += dy

    def left(self, amt):
        # move(-amt, 0) would look for a function outside the class.
        self.move(-amt, 0)
```

如果你想对实例进行操作，你总是要显式地引用它（例如，`self`）。

从这组练习开始，我们将对前面章节中的现有代码进行一系列更改。你必须有一个能正常运行的练习 3.18 版本才能开始。如果你没有，请到 `Solutions/3_18` 目录中找到解决方案代码并使用。复制它也可以。
