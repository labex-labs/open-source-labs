# Ajout d'opérations mathématiques

Pour l'instant, `MutInt` ne prend pas en charge l'addition. En Python, une classe personnalisée peut implémenter des méthodes spéciales, aussi appelées méthodes magiques ou « dunder » car leurs noms sont entourés de deux caractères de soulignement. Ajoutons les méthodes nécessaires à l'addition.

1. Ouvrez `mutint.py` dans le WebIDE et remplacez son contenu par le code suivant :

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

    def __str__(self):
        """Return a string representation for printing."""
        return str(self.value)

    def __repr__(self):
        """Return a developer-friendly string representation."""
        return f'MutInt({self.value!r})'

    def __format__(self, fmt):
        """Support string formatting with format specifications."""
        return format(self.value, fmt)

    def __add__(self, other):
        """Handle addition: self + other."""
        if isinstance(other, MutInt):
            return MutInt(self.value + other.value)
        elif isinstance(other, int):
            return MutInt(self.value + other)
        else:
            return NotImplemented

    def __radd__(self, other):
        """Handle reversed addition: other + self."""
        # For commutative operations like +, we can reuse __add__
        return self.__add__(other)

    def __iadd__(self, other):
        """Handle in-place addition: self += other."""
        if isinstance(other, MutInt):
            self.value += other.value
            return self
        elif isinstance(other, int):
            self.value += other
            return self
        else:
            return NotImplemented
```

La classe comprend trois nouvelles méthodes :

- `__add__()` est appelée quand `MutInt` se trouve à gauche de l'opérateur `+`. Elle accepte un autre `MutInt` ou un `int`, renvoie un nouvel objet contenant la somme et renvoie `NotImplemented` pour les autres types afin que Python puisse essayer une autre méthode ou déclencher une `TypeError`.
- `__radd__()` est appelée quand `MutInt` se trouve à droite de `+`. Comme l'addition est commutative, elle peut réutiliser `__add__()`.
- `__iadd__()` traite `+=`. Elle modifie l'objet `MutInt` existant, puis le renvoie, au lieu d'en créer un nouveau.

2. Créez `test_math_ops.py` pour tester ces méthodes :

```python
# test_math_ops.py

from mutint import MutInt

# Create MutInt objects
a = MutInt(3)
b = MutInt(5)

# Test regular addition
c = a + b
print(f"a + b = {c}")

# Test addition with int
d = a + 10
print(f"a + 10 = {d}")

# Test reversed addition
e = 7 + a
print(f"7 + a = {e}")

# Test in-place addition
print(f"Before a += 5: a = {a}")
a += 5
print(f"After a += 5: a = {a}")

# Test in-place addition with reference sharing
f = a  # f and a point to the same object
print(f"Before a += 10: a = {a}, f = {f}")
a += 10
print(f"After a += 10: a = {a}, f = {f}")

# Test unsupported operation
try:
    result = a + 3.5  # Adding a float is not supported
    print(f"a + 3.5 = {result}")
except TypeError as e:
    print(f"Error when adding float: {e}")
```

Ce script teste l'addition entre deux objets, l'addition d'un entier, l'addition inversée, l'addition en place et le cas non pris en charge d'un flottant.

3. Exécutez le script :

```bash
python3 /home/labex/project/test_math_ops.py
```

Le résultat doit ressembler à ceci :

```
a + b = MutInt(8)
a + 10 = MutInt(13)
7 + a = MutInt(10)
Before a += 5: a = MutInt(3)
After a += 5: a = MutInt(8)
Before a += 10: a = MutInt(8), f = MutInt(8)
After a += 10: a = MutInt(18), f = MutInt(18)
Error when adding float: unsupported operand type(s) for +: 'MutInt' and 'float'
```

`MutInt` prend maintenant en charge l'addition. Lors de `a += 10`, `a` et `f` affichent tous deux la nouvelle valeur : les deux variables pointent vers le même objet mutable.

Les listes intégrées sont également mutables :

```python
a = [1, 2, 3]
b = a
a += [4, 5]  # Both a and b are updated
```

À l'inverse, un tuple est immuable. L'opération `+=` crée alors un nouvel objet et `d` continue de référencer l'ancien :

```python
c = (1, 2, 3)
d = c
c += (4, 5)  # c is a new object, d still points to the old one
```

Dans `MutInt`, `__add__()` traite l’opérande `other` : `a + b` et `b + a` produisent un nouvel objet `MutInt`. L’opérande `other` non pris en charge ne donne pas un objet `MutInt` ; l’opérateur `+=` met à jour l’objet `MutInt` existant. La classe `MutInt` conserve ainsi sa mutabilité.

La méthode spéciale `__add__` définit le comportement de l’addition directe de `MutInt`.
