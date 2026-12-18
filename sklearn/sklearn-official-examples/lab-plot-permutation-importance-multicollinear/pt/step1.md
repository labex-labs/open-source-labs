# Treinar um Classificador de Floresta Aleatória

Nesta etapa, você carregará o conjunto de dados de câncer de mama de Wisconsin e ajustará um modelo de floresta aleatória. Use Matplotlib 3.9 ou posterior e execute todas as células no mesmo notebook. Anote a acurácia no conjunto de teste para compará-la mais tarde com a do modelo reduzido.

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
