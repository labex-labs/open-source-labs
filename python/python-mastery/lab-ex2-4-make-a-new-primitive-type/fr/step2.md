# Amélioration de la représentation sous forme de chaîne de caractères

Quand vous affichez directement un objet `MutInt`, Python produit un texte comme `<__main__.MutInt object at 0x...>`. Cette représentation n'indique pas sa valeur. Nous allons définir des méthodes spéciales pour rendre l'objet plus facile à comprendre.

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
```

La classe `MutInt` dispose maintenant de trois méthodes importantes :

- `__str__()` est appelée par `str()` et par `print()` sur un objet `MutInt` ; cette méthode doit renvoyer une chaîne lisible par une personne.
- `__repr__()` fournit la représentation « officielle » de l'objet, surtout utile au débogage. Idéalement, son résultat peut être passé à `eval()` pour recréer l'objet.
- `__format__()` permet d'utiliser les spécifications de formatage de chaînes avec un objet `MutInt`, par exemple pour l'alignement ou le format des nombres.

2. Créez `test_string_repr.py` pour tester ces méthodes :

```python
# test_string_repr.py

from mutint import MutInt

# Create a MutInt object
a = MutInt(3)

# Test string representation
print(f"str(a): {str(a)}")
print(f"repr(a): {repr(a)}")

# Test direct printing
print(f"Print a: {a}")

# Test string formatting
print(f"Formatted with padding: '{a:*^10}'")
print(f"Formatted as decimal: '{a:d}'")

# Test mutability
a.value = 42
print(f"After changing value, repr(a): {repr(a)}")
```

Ce fichier importe la classe, crée un `MutInt` de valeur `3`, puis teste `__str__()` et `__repr__()` avec `str()` et `repr()`. Il teste également l'affichage direct, le formatage et la mutabilité de l'objet.

3. Exécutez le script de test :

```bash
python3 /home/labex/project/test_string_repr.py
```

Python exécute `test_string_repr.py` et doit afficher un résultat similaire à celui-ci :

```
str(a): 3
repr(a): MutInt(3)
Print a: 3
Formatted with padding: '****3*****'
Formatted as decimal: '3'
After changing value, repr(a): MutInt(42)
```

La représentation affiche maintenant la valeur interne, et le formatage des chaînes fonctionne comme avec des entiers ordinaires.

`__str__()` vise un affichage convivial. `__repr__()` vise une représentation utile au débogage qui, idéalement, recrée l'objet lorsqu'elle est passée à `eval()` ; c'est pourquoi elle inclut le nom de la classe. Enfin, `__format__()` permet d'appliquer les spécifications de formatage prévues par Python.

Pour `MutInt`, `__str__()` définit le texte lisible ; `__repr__()` donne une représentation utile au débogage de `MutInt`, et `__repr__()` peut aider à reconstruire l’objet `MutInt`.
