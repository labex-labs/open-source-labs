# Instanzmethoden

Instanzmethoden sind Funktionen, die auf Instanzen eines Objekts angewendet werden.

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

Das Objekt selbst wird immer als erstes Argument übergeben.

```python
a = Player(2, 3)
a.move(1, 2)  # self is a, dx is 1, and dy is 2
print(a.x, a.y)  # 3 5
```

Konventionell wird die Instanz `self` genannt. Der tatsächliche Name, der verwendet wird, ist jedoch unwichtig. Das Objekt wird immer als erstes Argument übergeben. Es ist lediglich der Python-Programmierstil, diesen Argument `self` zu nennen.
