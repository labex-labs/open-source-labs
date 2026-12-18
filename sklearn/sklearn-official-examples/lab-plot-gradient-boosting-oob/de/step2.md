# Klassifikator mit OOB-Schätzungen anpassen

In diesem Schritt passen Sie `GradientBoostingClassifier` an die Trainingsdaten an. Bei `subsample=0.7` verwendet jede Stufe 70 % der Trainingszeilen. Die übrigen Zeilen dieser Stufe liefern eine Out-of-Bag-Schätzung (OOB) des Verlusts. Welche Teilmenge ausgelassen wird, ändert sich von Stufe zu Stufe.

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
