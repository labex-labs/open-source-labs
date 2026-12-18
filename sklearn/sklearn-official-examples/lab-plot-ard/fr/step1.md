# Générer un jeu de données synthétiques

Dans cette étape, vous allez générer 100 échantillons comportant 100 variables. Seules dix variables contribuent à la cible, avant l'ajout d'un bruit gaussien. Exécutez toutes les cellules dans l'ordre avec scikit-learn 1.3 ou une version ultérieure, pandas, NumPy, Matplotlib et seaborn. Comme le nombre de variables est aussi élevé que celui des échantillons, les estimations par moindres carrés peuvent être instables.

```python
from sklearn.datasets import make_regression

X, y, true_weights = make_regression(
    n_samples=100,
    n_features=100,
    n_informative=10,
    noise=8,
    coef=True,
    random_state=42,
)
```
