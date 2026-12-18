# Création d'une classe MutInt de base

Commençons par créer une classe de base pour notre entier mutable. Une classe sert de modèle pour créer des objets. Dans cette étape, nous allons poser les fondations de ce type personnalisé.

1. Dans le WebIDE, ouvrez le répertoire `/home/labex/project`. Le WebIDE est un environnement de développement intégré dans lequel vous pouvez écrire, modifier et exécuter du code. Le répertoire du projet permet de garder les fichiers ensemble.

2. Ouvrez `mutint.py`, créé lors de la préparation du lab. Ce fichier accueillera la définition de la classe `MutInt`.

3. Ajoutez le code suivant pour définir une classe `MutInt` de base :

```python
# mutint.py

class MutInt:
    """
    A mutable integer class that allows its value to be modified after creation.
    """
    __slots__ = ['value']

    def __init__(self, value):
        """Initialize with an integer value."""
        self.value = value
```

L'attribut `__slots__` déclare les attributs que les instances de cette classe peuvent posséder. Ici, chaque objet `MutInt` ne stocke qu'une seule valeur, dans `value`. Cette déclaration permet également une représentation des attributs qui utilise moins de mémoire.

La méthode `__init__` initialise une instance au moment de sa création : elle reçoit `value` et le stocke dans l'attribut `value` de l'objet.

Testons la classe `MutInt` avec le script Python `test_mutint.py`.

4. Dans le même répertoire, créez un fichier `test_mutint.py` :

```python
# test_mutint.py

from mutint import MutInt

# Create a MutInt object
a = MutInt(3)
print(f"Created MutInt with value: {a.value}")

# Modify the value (demonstrating mutability)
a.value = 42
print(f"Modified value to: {a.value}")

# Try adding (this will fail)
try:
    result = a + 10
    print(f"Result of a + 10: {result}")
except TypeError as e:
    print(f"Error when adding: {e}")
```

Ce script importe `MutInt`, crée un objet initialisé à `3`, affiche sa valeur, la remplace par `42` et l'affiche de nouveau. Il essaie ensuite d'ajouter `10` à cet objet. Cette dernière opération échoue, car nous n'avons pas encore défini l'addition pour `MutInt`.

5. Dans le terminal, exécutez le script :

```bash
python3 /home/labex/project/test_mutint.py
```

Le terminal affiche un résultat semblable à celui-ci :

```
Created MutInt with value: 3
Modified value to: 42
Error when adding: unsupported operand type(s) for +: 'MutInt' and 'int'
```

La classe `MutInt` stocke et met à jour correctement une valeur. Elle présente toutefois plusieurs limites :

- Son affichage n'est pas encore parlant.
- Elle ne prend pas en charge les opérations mathématiques comme l'addition.
- Elle ne prend pas en charge les comparaisons.
- Elle ne prend pas en charge les conversions de type.

Les prochaines étapes ajouteront ces fonctions afin que `MutInt` se comporte davantage comme un type numérique intégré.

En résumé, `mutint.py` définit `MutInt` et son `__slots__` décrit les attributs autorisés.
