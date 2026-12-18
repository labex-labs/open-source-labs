# Обучение классификатора с оценками OOB

На этом шаге обучите `GradientBoostingClassifier` на обучающей выборке. При `subsample=0.7` на каждом этапе используется 70% обучающих строк. Для оценки потерь out-of-bag (OOB) на этом этапе берутся остальные строки. Состав подвыборок меняется от этапа к этапу.

```python
from sklearn.ensemble import GradientBoostingClassifier

params = {
    "n_estimators": 100,
    "learning_rate": 0.1,
    "subsample": 0.7,
    "max_depth": 3,
    "min_samples_leaf": 1,
    "random_state": 1
}

clf = GradientBoostingClassifier(**params)
clf.fit(X_train, y_train)
print(len(clf.oob_scores_))
```
