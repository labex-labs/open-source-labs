# Class Scoping

A class has its own namespace. Inside a method, a bare name like `move` does not automatically refer to another method of the class. Use `self.move` to call it on the current instance.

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

If you want to operate on an instance, you always refer to it explicitly (e.g., `self`).

Starting with this set of exercises, we start to make a series of changes to existing code from previous sections. It is critical that you have a working version of Exercise 3.18 to start. If you don't have that, please work from the solution code found in the `Solutions/3_18` directory. It's fine to copy it.
