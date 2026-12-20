# Métodos de instancia

Los métodos de instancia son funciones aplicadas a las instancias de un objeto.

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

El objeto mismo siempre se pasa como primer argumento.

```python
a = Player(2, 3)
a.move(1, 2)  # self is a, dx is 1, and dy is 2
print(a.x, a.y)  # 3 5
```

Por convención, la instancia se llama `self`. Sin embargo, el nombre real utilizado no es importante. El objeto siempre se pasa como primer argumento. Es simplemente un estilo de programación de Python llamar a este argumento `self`.
