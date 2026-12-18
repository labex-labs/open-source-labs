# Comprendre la complexité de l'importation de packages

Dans cette étape, vous allez examiner le package `structly` fourni dans le WebIDE. En travaillant avec des packages Python, vous constaterez vite que les importations de modules peuvent devenir complexes et verbeuses. Cela nuit à la lisibilité et rend le code plus difficile à écrire. Nous allons étudier ce problème et voir comment simplifier les importations.

## Structure actuelle des importations

Commençons par ouvrir le terminal. Il permet d'interagir avec le système d'exploitation. Une fois le terminal ouvert, accédez au répertoire du projet, où se trouvent les fichiers associés à notre projet Python, avec la commande `cd` (« change directory », changer de répertoire).

```bash
cd ~/project
```

Examinons maintenant la structure du package `structly`. En Python, un package permet d'organiser des modules liés entre eux. La commande `ls -la` liste tous les fichiers et répertoires du package, y compris les fichiers cachés.

```bash
ls -la structly
```

Vous remarquerez plusieurs modules Python dans `structly`. Ils contiennent des fonctions et des classes que nous pouvons utiliser. Pour accéder à leurs fonctionnalités, il faut actuellement écrire de longues instructions d'importation, par exemple :

```python
from structly.structure import Structure
from structly.reader import read_csv_as_instances
from structly.tableformat import create_formatter, print_table
```

Ces chemins d'importation sont fastidieux, surtout lorsqu'ils doivent être répétés. Ils nuisent aussi à la lisibilité et compliquent la compréhension ou le débogage. Dans ce lab, nous allons organiser le package pour simplifier ces importations.

Examinons le contenu du fichier `__init__.py` du package. Python exécute ce fichier lorsqu'un package est importé ; il peut servir à initialiser le package et à configurer les importations nécessaires.

```bash
cat structly/__init__.py
```

Le fichier `__init__.py` est probablement vide ou ne contient que très peu de code. Dans les étapes suivantes, nous le modifierons pour simplifier les importations.

## Objectif

À la fin du lab, nous voulons pouvoir utiliser des instructions d'importation beaucoup plus simples. À la place des longs chemins présentés plus haut, nous pourrons écrire :

```python
from structly import Structure, read_csv_as_instances, create_formatter, print_table
```

Ou même :

```python
from structly import *
```

Ces importations plus simples rendent le code plus clair et plus facile à utiliser, et font gagner du temps lors de l'écriture et de la maintenance.

Le package `structly` contient également le fichier `__init__.py`, exécuté lors de son importation.
