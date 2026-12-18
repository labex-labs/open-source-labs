# Création d'une distribution source

Dans cette étape, vous allez créer l'archive source avec l'interpréteur Python 3 du lab, puis examiner son contenu.

```bash
cd ~/project/porty-app
python3 setup.py sdist
tar -tzf dist/porty-0.0.1.tar.gz
```

Vérifiez que `portfolio.csv`, `prices.csv`, `setup.py` et `porty/stock.py` apparaissent sous le préfixe `porty-0.0.1`. Si un fichier CSV manque, vérifiez son emplacement et l'orthographe de `MANIFEST.in`, puis reconstruisez l'archive.
