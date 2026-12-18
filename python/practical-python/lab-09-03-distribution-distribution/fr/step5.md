# Commentaire

Dans cette étape, vous allez vérifier la copie installée depuis un emplacement extérieur à l'arborescence source. Sinon, Python pourrait trouver le dossier local en premier.

```bash
cd ~/project
~/project/porty-env/bin/python -c "import porty.stock; print(porty.stock.__file__)"
```

Le chemin doit se trouver sous `porty-env` et se terminer par `porty/stock.py`. Cet exemple n'utilise que du Python pur. Des dépendances supplémentaires ou des extensions compilées peuvent nécessiter d'autres outils de compilation.
