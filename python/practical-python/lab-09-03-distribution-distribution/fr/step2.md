# Création de MANIFEST.in

Dans cette étape, vous allez inclure deux fichiers CSV dans l'archive source. Créez `MANIFEST.in` à côté de `setup.py` dans `~/project/porty-app`, puis ajoutez la ligne suivante.

```text
include *.csv
```

Ce motif inclut les fichiers CSV situés à la racine du projet dans la distribution source. Il ne les installe pas comme des modules Python importables.
