# Обучение классификатора случайного леса

На этом шаге загрузите набор данных Wisconsin о раке молочной железы и обучите случайный лес. Используйте Matplotlib версии 3.9 или новее и выполняйте все ячейки в одной тетради. Запишите долю верных ответов (accuracy) на тестовой выборке, чтобы позднее сравнить её с результатом модели на сокращённом наборе признаков.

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
