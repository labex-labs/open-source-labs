# Escopo de Classe (Class Scoping)

Uma classe tem seu próprio espaço de nomes. Dentro de um método, o nome `move` sozinho não se refere automaticamente a outro método da classe. Use `self.move` para chamá-lo na instância atual.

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

Se você deseja operar em uma instância, você sempre se refere a ela explicitamente (por exemplo, `self`).

Começando com este conjunto de exercícios, começamos a fazer uma série de mudanças no código existente das seções anteriores. É fundamental que você tenha uma versão funcional do Exercício 3.18 para começar. Se você não tiver isso, trabalhe a partir do código da solução encontrado no diretório `Solutions/3_18`. É bom copiá-lo.
