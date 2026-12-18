# Implémentation d'opérations de comparaison

Les objets `MutInt` ne peuvent pas encore être comparés entre eux ni avec des entiers ordinaires. Les opérateurs `==`, `<`, `<=`, `>` et `>=` servent notamment au tri, au filtrage et aux conditions. Nous allons ajouter ces opérations à la classe.

1. Ouvrez `mutint.py` dans le WebIDE et remplacez son contenu par le code suivant :

```python
# mutint.py

from functools import total_ordering

@total_ordering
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

    def __eq__(self, other):
        """Handle equality comparison: self == other."""
        if isinstance(other, MutInt):
            return self.value == other.value
        elif isinstance(other, int):
            return self.value == other
        else:
            return NotImplemented

    def __lt__(self, other):
        """Handle less-than comparison: self < other."""
        if isinstance(other, MutInt):
            return self.value < other.value
        elif isinstance(other, int):
            return self.value < other
        else:
            return NotImplemented
```

Voici les principales modifications apportées à `MutInt` :

1. Le décorateur `@total_ordering` du module `functools` évite d'écrire manuellement toutes les méthodes d'ordre. En définissant `__eq__()` et une méthode d'ordre — ici `__lt__()` — il fournit les quatre autres méthodes `__ne__`, `__le__`, `__gt__` et `__ge__`.
2. `__eq__()` gère l'égalité (`==`) entre deux objets `MutInt`, ou entre un objet `MutInt` et un entier.
3. `__lt__()` gère la comparaison « inférieur à » (`<`) entre ces mêmes types. Pour `MutInt`, `__lt__()` compare les valeurs et accepte aussi un entier ordinaire ; `__lt__()` est la méthode d’ordre utilisée avec `@total_ordering`.

4. Créez `test_comparisons.py` pour tester les méthodes :

```python
# test_comparisons.py

from mutint import MutInt

# Create MutInt objects
a = MutInt(3)
b = MutInt(3)
c = MutInt(5)

# Test equality
print(f"a == b: {a == b}")  # Should be True (same value)
print(f"a == c: {a == c}")  # Should be False (different values)
print(f"a == 3: {a == 3}")  # Should be True (comparing with int)
print(f"a == 5: {a == 5}")  # Should be False (different values)

# Test less than
print(f"a < c: {a < c}")    # Should be True (3 < 5)
print(f"c < a: {c < a}")    # Should be False (5 is not < 3)
print(f"a < 4: {a < 4}")    # Should be True (3 < 4)

# Test other comparisons (provided by @total_ordering)
print(f"a <= b: {a <= b}")  # Should be True (3 <= 3)
print(f"a > c: {a > c}")    # Should be False (3 is not > 5)
print(f"c >= a: {c >= a}")  # Should be True (5 >= 3)

# Test with a different type
print(f"a == '3': {a == '3'}")  # Should be False (different types)
```

Le script compare plusieurs objets `MutInt`, des entiers et une chaîne de caractères. Ces tests montrent comment les méthodes réagissent aux types pris en charge et à un type différent.

3. Exécutez le script :

```bash
python3 /home/labex/project/test_comparisons.py
```

Vous devez voir un résultat similaire à celui-ci :

```
a == b: True
a == c: False
a == 3: True
a == 5: False
a < c: True
c < a: False
a < 4: True
a <= b: True
a > c: False
c >= a: True
a == '3': False
```

La classe `MutInt` prend désormais en charge les comparaisons. Le décorateur `@total_ordering` déduit les méthodes manquantes à partir de `__eq__()` et de `__lt__()`.

Pour rendre une classe personnalisée plus polyvalente, ses méthodes de comparaison peuvent prendre en charge à la fois les objets du même type et les types intégrés pertinents. Ici, les méthodes comparent `MutInt` à un autre `MutInt` ou à un entier.

Pour `MutInt`, `__eq__()` compare les valeurs. La méthode `__eq__()` prend en charge un autre `MutInt` ou un entier. `__eq__()` et `__lt__()` sont les deux méthodes définies ; `__lt__()` compare les valeurs de `MutInt`, `__lt__()` compare aussi un entier, et `__lt__()` fournit la relation d’ordre.

La méthode `__eq__` compare les valeurs, et `__lt__` définit l’ordre. `__eq__` vérifie aussi l’égalité avec un entier ; `__lt__` compare également un `MutInt` à un entier.

Avec ces règles, `__eq__` et `__lt__` permettent de comparer `MutInt` aux types compatibles.
