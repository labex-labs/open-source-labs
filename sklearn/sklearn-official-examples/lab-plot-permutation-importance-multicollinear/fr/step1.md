# Entraîner un classifieur Random Forest

Dans cette étape, vous allez charger le jeu de données du cancer du sein du Wisconsin et ajuster une forêt aléatoire. Utilisez Matplotlib 3.9 ou une version ultérieure et exécutez toutes les cellules dans un même notebook. Notez le taux de bonnes prédictions obtenu sur le jeu de test afin de le comparer plus tard à celui du modèle réduit.

```python
from collections import defaultdict
import numpy as np
import matplotlib.pyplot as plt
from scipy.cluster import hierarchy
from scipy.spatial.distance import squareform
from scipy.stats import spearmanr
from sklearn.datasets import load_breast_cancer
from sklearn.ensemble import RandomForestClassifier
from sklearn.inspection import permutation_importance
from sklearn.model_selection import train_test_split

data = load_breast_cancer()
X, y = data.data, data.target
X_train, X_test, y_train, y_test = train_test_split(X, y, random_state=42)

clf = RandomForestClassifier(n_estimators=100, random_state=42)
clf.fit(X_train, y_train)
print("Accuracy on test data: {:.2f}".format(clf.score(X_test, y_test)))
```
