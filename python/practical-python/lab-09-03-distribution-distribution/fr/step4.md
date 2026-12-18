# Installation de votre code

Dans cette étape, vous allez installer l'archive dans un environnement virtuel dédié. L'image du lab fournit déjà `pip` et les outils de compilation. Utilisez `--without-pip` pour ne pas installer `pip` dans l'environnement et `--system-site-packages` pour rendre visibles les outils installés sur le système. Cet environnement peut ainsi accéder aux packages du système.

```bash
cd ~/project/porty-app/dist
python3 -m venv --without-pip --system-site-packages ~/project/porty-env
~/project/porty-env/bin/python -m pip install --no-index --no-build-isolation ./porty-0.0.1.tar.gz
```

L'installation utilise l'archive locale et les outils de compilation déjà disponibles. Vérifiez que `porty-0.0.1` s'est installé correctement. Si l'archive est absente, revenez à l'étape de création.
