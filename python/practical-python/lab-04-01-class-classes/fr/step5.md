# Méthodes d'instance

Les méthodes d'instance sont des fonctions appliquées à des instances d'un objet.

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

L'objet lui-même est toujours passé en premier argument.

```python
a = Player(2, 3)
a.move(1, 2)  # self is a, dx is 1, and dy is 2
print(a.x, a.y)  # 3 5
```

Par convention, l'instance est appelée `self`. Cependant, le nom réel utilisé n'est pas important. L'objet est toujours passé en premier argument. Il n'est que du style de programmation Python d'appeler cet argument `self`.
