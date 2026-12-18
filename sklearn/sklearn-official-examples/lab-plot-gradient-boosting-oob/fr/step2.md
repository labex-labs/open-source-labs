# Ajuster le classifieur avec les estimations OOB

Dans cette étape, vous allez ajuster `GradientBoostingClassifier` sur le jeu d'entraînement. Avec `subsample=0.7`, chaque étape utilise 70 % des lignes d'entraînement. Les autres lignes de cette étape servent à estimer la perte hors sac (OOB). Les sous-ensembles varient d'une étape à l'autre.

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
