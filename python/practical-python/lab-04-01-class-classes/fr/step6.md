# Portée des classes

Une classe possède son propre espace de noms. Dans une méthode, le nom `move` seul ne désigne pas automatiquement une autre méthode de la classe. Utilisez `self.move` pour l’appeler sur l’instance courante.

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

Si vous voulez opérer sur une instance, vous la référencez toujours explicitement (par exemple, `self`).

À partir de cet ensemble d'exercices, nous commençons à apporter une série de modifications au code existant des sections précédentes. Il est crucial d'avoir une version fonctionnelle de l'Exercice 3.18 pour commencer. Si vous n'en avez pas, veuillez travailler à partir du code de solution trouvé dans le répertoire `Solutions/3_18`. Il est possible de le copier.
