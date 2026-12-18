# Random-Forest-Klassifikator trainieren

In diesem Schritt laden Sie den Wisconsin-Brustkrebsdatensatz und trainieren einen Random Forest. Verwenden Sie Matplotlib 3.9 oder höher und führen Sie alle Zellen im selben Notebook aus. Notieren Sie sich die Genauigkeit auf den Testdaten, um sie später mit dem reduzierten Modell zu vergleichen.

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
