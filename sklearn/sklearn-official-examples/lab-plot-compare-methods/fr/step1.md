# Préparer le jeu de données

Dans cette étape, vous allez générer une courbe en S de 500 points en trois dimensions. Exécutez chaque cellule dans le même notebook avec scikit-learn 1.5 ou une version ultérieure. La dimension cible est de deux. Les méthodes fondées sur le voisinage utiliseront douze voisins.

```python
import matplotlib.pyplot as plt
from matplotlib import ticker

# unused but required import for doing 3d projections with matplotlib < 3.2
import mpl_toolkits.mplot3d  # noqa: F401

from sklearn import manifold, datasets

n_samples = 500
n_neighbors = 12
n_components = 2
S_points, S_color = datasets.make_s_curve(n_samples, random_state=0)

```
