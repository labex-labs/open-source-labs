# Création d'un fichier setup.py

Dans cette étape, vous allez préparer un petit package à partir des fichiers fournis. L'exercice utilise le flux de travail `setup.py` déjà présent dans le projet. Commencez dans un espace de travail neuf. Vérifiez qu'aucun dossier `porty-app` existant ne sera écrasé avant de copier les fichiers.

```bash
cd ~/project
ls
```

Si vous avez déjà un projet portant ce nom, mettez-le à l'abri avant de continuer. Dans un espace de travail neuf, regroupez les modules Python dans `porty` et conservez les fichiers de données dans le dossier parent.

```bash
mkdir -p porty-app/porty
cp __init__.py fileparse.py follow.py pcost.py portfolio.py report.py stock.py tableformat.py ticker.py typedproperty.py porty-app/porty/
cp portfolio.csv prices.csv README.txt porty-app/
cd porty-app
```

Enregistrez ce fichier sous `~/project/porty-app/setup.py`. Le mécanisme de recherche de packages repère des packages tels que `porty` dans le projet courant.

```python
# setup.py
import setuptools

setuptools.setup(
    name="porty",
    version="0.0.1",
    author="Your Name",
    author_email="you@example.com",
    description="Practical Python Code",
    packages=setuptools.find_packages(),
)
```
