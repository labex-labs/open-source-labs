# Ajustar un clasificador con estimaciones OOB

En este paso ajustarás `GradientBoostingClassifier` usando solo el conjunto de entrenamiento. Con `subsample=0.7`, cada etapa usa el 70 % de las filas de entrenamiento. Las filas restantes de esa etapa proporcionan una estimación OOB de la pérdida. Estos subconjuntos cambian de una etapa a otra.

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
