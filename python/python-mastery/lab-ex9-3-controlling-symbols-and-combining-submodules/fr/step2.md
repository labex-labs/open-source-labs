# Contrôler les symboles exportés avec __all__

Dans cette étape, vous allez définir les noms publics de trois modules et les réexporter depuis le package.

## Qu'est-ce que `__all__` ?

Lorsqu'un module définit `__all__`, une importation avec joker utilise les noms de cette liste. Cela n'empêche pas d'importer explicitement d'autres noms.

## Modifier chaque sous-module

Dans le WebIDE, ajoutez une déclaration près du début de chaque fichier existant. Conservez les importations et les définitions déjà présentes. Dans `structly/structure.py`, exportez la classe de base.

```python
__all__ = ['Structure']
```

Dans `structly/reader.py`, exportez les deux fonctions de lecture définies dans ce fichier. Lister un nom inexistant ferait échouer une importation avec joker.

```python
__all__ = ['read_csv_as_instances', 'read_csv_as_dicts']
```

Dans `structly/tableformat.py`, exportez la fonction de fabrique et la fonction d'affichage.

```python
__all__ = ['create_formatter', 'print_table']
```

## Importations unifiées dans `__init__.py`

Enregistrez le contenu suivant dans `structly/__init__.py`. Le point initial désigne un module de ce package.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```

## Tester les modifications

Créez `~/project/test_structly.py` avec le code suivant.

```python
# A simple test to verify our imports work correctly

from structly import Structure
from structly import read_csv_as_instances
from structly import create_formatter, print_table

print("Successfully imported all required symbols!")
```

Exécutez le test dans le terminal.

```bash
cd ~/project
python3 test_structly.py
```

Le résultat attendu est `Successfully imported all required symbols!`. Si un nom manque, comparez les déclarations aux noms des fonctions présentes dans les fichiers fournis.

La déclaration `__all__` énumère les noms publics utilisés par l’importation avec joker.
