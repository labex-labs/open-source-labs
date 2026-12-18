# Importer les bibliothèques nécessaires et générer des données

Dans cette étape, vous allez générer deux groupes de points d'entraînement avec NumPy. Exécutez les cellules dans l'ordre, dans un même notebook. Les points de test réguliers proviennent de la même distribution. Les points échantillonnés uniformément simulent des anomalies, même si certains peuvent se trouver à l'intérieur des groupes.

```python
import numpy as np
import matplotlib.pyplot as plt
from sklearn import svm
from matplotlib.lines import Line2D

np.random.seed(42)

# Generate train data
X = 0.3 * np.random.randn(100, 2)
X_train = np.r_[X + 2, X - 2]

# Generate some regular novel observations
X = 0.3 * np.random.randn(20, 2)
X_test = np.r_[X + 2, X - 2]

# Generate some abnormal novel observations
X_outliers = np.random.uniform(low=-4, high=4, size=(20, 2))
```
