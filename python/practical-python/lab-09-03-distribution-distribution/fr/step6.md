# Exercice 9.5 : Créer un package

Dans cette étape, examinez votre package comme si vous deviez le transmettre à un collègue. Comparez l'arborescence de `porty-app/` avec les étapes précédentes. Où `setup.py` et `MANIFEST.in` doivent-ils se trouver par rapport à `porty/` ?

```bash
cd ~/project
ls porty-app
ls porty-app/porty
~/project/porty-env/bin/python -c "from importlib.metadata import version; print(version('porty'))"
```

La version attendue est `0.0.1`. Repérez dans `dist/` l'archive à partager. Les fichiers produits par la compilation, tels que `porty.egg-info`, peuvent également être présents.

Consultez la solution de cette étape dans `result_9.5.md`.
