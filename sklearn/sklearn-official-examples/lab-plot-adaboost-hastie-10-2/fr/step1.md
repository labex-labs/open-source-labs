# Préparer les données et les modèles de référence

Dans cette étape, vous allez reproduire une comparaison historique. Démarrez avec un noyau de notebook neuf dans le laboratoire. L'implémentation d'origine de `SAMME.R` n'est plus disponible à partir de scikit-learn 1.6. La première cellule télécharge la roue scikit-learn 1.5.2 dans un répertoire temporaire propre à ce noyau et utilise les bibliothèques scientifiques déjà installées dans le laboratoire. Une connexion réseau est nécessaire. Vérifiez que la cellule affiche `1.5.2`. Si scikit-learn a déjà été importé, redémarrez le noyau avant d'exécuter les cellules suivantes dans l'ordre.

```python
import subprocess
import sys
import tempfile

if "sklearn" in sys.modules:
    raise RuntimeError("Restart the kernel before this example")
wheel_dir = tempfile.TemporaryDirectory()
subprocess.run(
    [sys.executable, "-m", "pip", "install", "--quiet", "--only-binary=:all:",
     "--no-deps", "--target", wheel_dir.name, "scikit-learn==1.5.2"],
    check=True,
)
sys.path.insert(0, wheel_dir.name)
import sklearn

print(sklearn.__version__)
```

Générez un jeu de classification binaire de 12 000 observations et réservez les 2 000 dernières au test. Utilisez `DecisionTreeClassifier` pour créer deux modèles de référence : un arbre de décision de profondeur 1 avec `max_depth=1` (une seule séparation et deux nœuds fils) et un arbre avec `max_depth=9`.

```python
from sklearn import datasets
from sklearn.model_selection import train_test_split
from sklearn.tree import DecisionTreeClassifier

X, y = datasets.make_hastie_10_2(n_samples=12_000, random_state=1)

n_estimators = 100
learning_rate = 1.0

X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=2_000, shuffle=False
)

dt_stump = DecisionTreeClassifier(max_depth=1, min_samples_leaf=1, random_state=1)
dt_stump.fit(X_train, y_train)
dt_stump_err = 1.0 - dt_stump.score(X_test, y_test)

dt = DecisionTreeClassifier(max_depth=9, min_samples_leaf=1, random_state=1)
dt.fit(X_train, y_train)
dt_err = 1.0 - dt.score(X_test, y_test)
```
