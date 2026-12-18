# Exporter tout depuis le package

Dans cette étape, vous allez définir les noms fournis par une importation avec joker de `structly`.

L'organisation des packages est essentielle pour bien gérer le code. Nous allons aller plus loin en définissant les symboles exportés au niveau du package. Exporter un symbole consiste à rendre une fonction, une classe ou une variable accessible à d'autres parties du code ou aux développeurs qui utilisent le package.

## Ajouter `__all__` au package

Dans un package Python, il peut être utile de contrôler les symboles accessibles avec `from structly import *`. La liste `__all__`, ajoutée au fichier `__init__.py` du package, détermine précisément les noms disponibles avec l’instruction `from structly import *`. Dans cette liste `__all__`, vous indiquez les symboles que cet `import *` doit rendre accessibles.

Créons ou mettons à jour `__init__.py`. La commande `touch` crée le fichier s'il n'existe pas.

```bash
touch ~/project/structly/__init__.py
```

Ouvrez ensuite `__init__.py` et ajoutez une liste `__all__` contenant tous les symboles à exporter, regroupés selon leur module d'origine (`structure`, `reader` et `tableformat`).

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *

# Define what symbols are exported when using "from structly import *"
__all__ = ['Structure',  # from structure
           'read_csv_as_instances', 'read_csv_as_dicts',  # from reader
           'create_formatter', 'print_table']  # from tableformat
```

Après avoir ajouté ce code, enregistrez le fichier et quittez l'éditeur.

## Comprendre `import *`

Le modèle `from module import *` est généralement déconseillé dans le code Python. Voici pourquoi cette forme d’`import *` peut poser problème :

- Il peut encombrer l'espace de noms avec des symboles inattendus et créer des conflits de noms.
- Il devient difficile de savoir de quel module provient un symbole, ce qui complique la compréhension et la maintenance.
- Il peut entraîner des problèmes de masquage lorsqu'une variable ou une fonction locale porte le même nom qu'un symbole d'un autre module, provoquant un comportement inattendu.

Il existe toutefois des cas où cette forme d'importation est adaptée :

- Pour les packages conçus comme un ensemble cohérent, elle peut faciliter l'accès aux symboles nécessaires.
- Si un package définit une interface claire avec `__all__`, cette liste permet de contrôler les symboles exportés et rend l'importation avec joker plus sûre.
- Pour un usage interactif, par exemple dans un REPL Python (« Read-Eval-Print Loop »), où importer tous les symboles d'un coup peut être pratique.

## Tester l'importation avec joker

Créons un autre fichier de test pour vérifier que tous les symboles peuvent être importés d'un coup. Utilisez `touch` pour créer le fichier.

```bash
touch ~/project/test_import_all.py
```

Ouvrez `test_import_all.py` et ajoutez le contenu suivant. Le code importe tous les symboles de `structly` puis vérifie la disponibilité de quelques symboles importants.

```python
# Test importing everything at once

from structly import *

# Try using the imported symbols
print(f"Structure symbol is available: {Structure is not None}")
print(f"read_csv_as_instances symbol is available: {read_csv_as_instances is not None}")
print(f"create_formatter symbol is available: {create_formatter is not None}")
print(f"print_table symbol is available: {print_table is not None}")

print("All symbols successfully imported!")
```

Enregistrez le fichier et quittez l'éditeur. Accédez au répertoire du projet avec `cd`, puis lancez le script Python.

```bash
cd ~/project
python3 test_import_all.py
```

Si tout est correctement configuré, le message confirme que tous les symboles ont été importés.

`__all__` définit la liste publique : l’instruction `import *` l’utilise, et un test `import *` vérifie les noms exposés.
