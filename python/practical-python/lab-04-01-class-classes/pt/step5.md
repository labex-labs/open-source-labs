# Métodos de Instância (Instance Methods)

Métodos de instância são funções aplicadas a instâncias de um objeto.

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

O próprio objeto é sempre passado como o primeiro argumento.

```python
a = Player(2, 3)
a.move(1, 2)  # self is a, dx is 1, and dy is 2
print(a.x, a.y)  # 3 5
```

Por convenção, a instância é chamada de `self`. No entanto, o nome real usado não é importante. O objeto é sempre passado como o primeiro argumento. É apenas um estilo de programação Python chamar este argumento de `self`.
