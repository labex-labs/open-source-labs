# Division des modules pour une meilleure organisation du code

Dans cette étape, vous allez transformer le module de formatage en package tout en conservant le chemin d'importation utilisé par le code appelant.

À mesure qu'un projet Python grandit, un module unique peut devenir volumineux et réunir plusieurs composants distincts mais liés. Il est alors judicieux de le répartir en un package composé de sous-modules. Le code devient plus organisé, plus facile à maintenir et plus évolutif.

## Comprendre la structure actuelle

Le module `tableformat.py` est un exemple de module volumineux : il contient plusieurs classes de formateurs, chacune responsable d'un format différent :

- `TableFormatter` (classe de base) définit la structure et les méthodes de base héritées et implémentées par les autres classes.
- `TextTableFormatter` formate les données en texte brut.
- `CSVTableFormatter` formate les données au format CSV (« Comma-Separated Values », valeurs séparées par des virgules).
- `HTMLTableFormatter` formate les données en HTML (« Hypertext Markup Language »).

Nous allons réorganiser ce module en package, avec des fichiers distincts pour chaque type de formateur. Le code sera ainsi plus modulaire et plus facile à gérer.

## Étape 1 : examiner le module

Utilisez un nouveau processus Python pour chaque test, afin de ne pas réutiliser des modules déjà importés.

```bash
cd ~/project/structly
ls tableformat.py
```

## Étape 2 : créer la nouvelle arborescence du package

Créons une arborescence pour le package : un répertoire `tableformat` contenant un sous-répertoire `formats`.

```bash
mkdir -p tableformat/formats
```

La commande `mkdir` crée des répertoires. L'option `-p` (« parents ») crée aussi les répertoires parents nécessaires. Si `tableformat` n'existe pas, elle le crée d'abord, puis crée `formats` à l'intérieur.

## Étape 3 : déplacer et renommer le fichier d'origine

Déplacez ensuite le fichier `tableformat.py` vers la nouvelle arborescence et renommez-le `formatter.py`.

```bash
mv tableformat.py tableformat/formatter.py
```

La commande `mv` déplace ou renomme des fichiers. Ici, elle place `tableformat.py` dans `tableformat` et le renomme `formatter.py`.

## Étape 4 : répartir le code dans des fichiers distincts

Créez maintenant les fichiers de chaque formateur et placez-y le code correspondant.

### 1. Créer le fichier du formateur de base

Ouvrez le fichier déplacé `tableformat/formatter.py`. Remplacez tout son contenu par cette implémentation compacte, conçue pour les trois formats simples utilisés dans le test. Elle ne reprend pas les arguments de formatage facultatifs de la version d'origine.

```python
# Base TableFormatter class and utility functions

__all__ = ['TableFormatter', 'print_table', 'create_formatter']

class TableFormatter:
    def headings(self, headers):
        '''
        Emit table headings.
        '''
        raise NotImplementedError()

    def row(self, rowdata):
        '''
        Emit a single row of table data.
        '''
        raise NotImplementedError()

def print_table(objects, columns, formatter):
    '''
    Make a nicely formatted table from a list of objects and attribute names.
    '''
    formatter.headings(columns)
    for obj in objects:
        rowdata = [getattr(obj, name) for name in columns]
        formatter.row(rowdata)

def create_formatter(fmt):
    '''
    Create an appropriate formatter given an output format name.
    '''
    if fmt == 'text':
        from .formats.text import TextTableFormatter
        return TextTableFormatter()
    elif fmt == 'csv':
        from .formats.csv import CSVTableFormatter
        return CSVTableFormatter()
    elif fmt == 'html':
        from .formats.html import HTMLTableFormatter
        return HTMLTableFormatter()
    else:
        raise ValueError(f'Unknown format {fmt}')
```

La variable `__all__` définit les symboles importés avec `from module import *`. Ici, seuls `TableFormatter`, `print_table` et `create_formatter` seront exportés.

La classe `TableFormatter` sert de classe de base. Elle définit `headings` et `row`, que les sous-classes doivent implémenter.

La fonction utilitaire `print_table` reçoit une liste d'objets, une liste de noms de colonnes et un formateur, puis affiche les données mises en forme.

La fonction de fabrique `create_formatter` reçoit le nom d'un format et renvoie l'objet formateur correspondant.

Enregistrez `formatter.py`, puis fermez l’éditeur.

### 2. Créer le formateur texte

```bash
touch tableformat/formats/text.py
```

Ajoutez uniquement la classe `TextTableFormatter` à ce fichier.

```python
# Text formatter implementation

__all__ = ['TextTableFormatter']

from ..formatter import TableFormatter

class TextTableFormatter(TableFormatter):
    '''
    Emit a table in plain-text format
    '''
    def headings(self, headers):
        print(' '.join('%10s' % h for h in headers))
        print(('-'*10 + ' ')*len(headers))

    def row(self, rowdata):
        print(' '.join('%10s' % d for d in rowdata))
```

La variable `__all__` indique que seul le symbole `TextTableFormatter` est importé avec `from module import *`.

L'instruction `from ..formatter import TableFormatter` importe la classe `TableFormatter` depuis le fichier `formatter.py` du répertoire parent.

`TextTableFormatter` hérite de `TableFormatter` et implémente `headings` et `row` pour afficher les données en texte brut.

Enregistrez `text.py`, puis fermez l’éditeur.

### 3. Créer le formateur CSV

```bash
touch tableformat/formats/csv.py
```

Ajoutez uniquement la classe `CSVTableFormatter` à ce fichier.

```python
# CSV formatter implementation

__all__ = ['CSVTableFormatter']

from ..formatter import TableFormatter

class CSVTableFormatter(TableFormatter):
    '''
    Output data in CSV format.
    '''
    def headings(self, headers):
        print(','.join(headers))

    def row(self, rowdata):
        print(','.join(str(d) for d in rowdata))
```

Comme précédemment, nous déclarons `__all__`, importons `TableFormatter` et implémentons `headings` et `row` pour mettre les données en forme CSV.

Enregistrez `csv.py`, puis fermez l’éditeur.

### 4. Créer le formateur HTML

```bash
touch tableformat/formats/html.py
```

Ajoutez uniquement la classe `HTMLTableFormatter` à ce fichier.

```python
# HTML formatter implementation

__all__ = ['HTMLTableFormatter']

from ..formatter import TableFormatter

class HTMLTableFormatter(TableFormatter):
    '''
    Output data in HTML format.
    '''
    def headings(self, headers):
        print('<tr>', end='')
        for h in headers:
            print(f'<th>{h}</th>', end='')
        print('</tr>')

    def row(self, rowdata):
        print('<tr>', end='')
        for d in rowdata:
            print(f'<td>{d}</td>', end='')
        print('</tr>')
```

Une fois encore, nous déclarons `__all__`, importons `TableFormatter` et implémentons `headings` et `row` pour mettre les données en forme HTML.

Enregistrez `html.py`, puis fermez l’éditeur.

## Étape 5 : créer les fichiers d'initialisation du package

En Python, les fichiers `__init__.py` marquent les répertoires comme packages. Créez-en un dans `tableformat` et un autre dans `formats`.

### 1. Créer celui du package `tableformat`

```bash
touch tableformat/__init__.py
```

Ajoutez le contenu suivant au fichier.

```python
# Re-export the original symbols from tableformat.py
from .formatter import create_formatter, print_table

__all__ = ['create_formatter', 'print_table']
```

Ces déclarations exposent `create_formatter` et `print_table` au niveau du package. Les classes concrètes restent dans leurs propres modules.

Enregistrez le fichier d’initialisation, puis fermez l’éditeur.

### 2. Créer celui du package `formats`

```bash
touch tableformat/formats/__init__.py
```

Vous pouvez laisser ce fichier vide ou lui ajouter une simple docstring :

```python
'''
Format implementations for different output formats.
'''
```

Cette docstring décrit brièvement le rôle du package `formats`.

Enregistrez les changements de package et quittez l’éditeur.

## Étape 6 : tester la nouvelle structure

Créons un test simple pour vérifier que les modifications fonctionnent.

```bash
cd ~/project
touch test_tableformat.py
```

Ajoutez ce contenu dans `test_tableformat.py`.

```python
# Test the tableformat package restructuring

from structly import *

# Create formatters of each type
text_fmt = create_formatter('text')
csv_fmt = create_formatter('csv')
html_fmt = create_formatter('html')

# Define some test data
class TestData:
    def __init__(self, name, value):
        self.name = name
        self.value = value

# Create a list of test objects
data = [
    TestData('apple', 10),
    TestData('banana', 20),
    TestData('cherry', 30)
]

# Test text formatter
print("\nText Format:")
print_table(data, ['name', 'value'], text_fmt)

# Test CSV formatter
print("\nCSV Format:")
print_table(data, ['name', 'value'], csv_fmt)

# Test HTML formatter
print("\nHTML Format:")
print_table(data, ['name', 'value'], html_fmt)
```

Le test importe les fonctions nécessaires depuis le package `structly`, crée un formateur de chaque type, prépare des données d'exemple et affiche ces données avec chaque formateur.

Enregistrez le fichier et quittez l'éditeur. Lancez ensuite le test :

```bash
python3 test_tableformat.py
```

Vous devriez voir les mêmes données présentées de trois façons différentes (texte, CSV et HTML). Si le résultat est conforme, la réorganisation du code a réussi.

Ces exemples utilisent des valeurs fixes. Pour traiter du texte arbitraire, utilisez un outil d'écriture CSV afin de gérer les guillemets, et échappez les valeurs avant de les afficher en HTML.

Le fichier `__init__.py` du package `tableformat` expose les fonctions publiques au niveau du package.
