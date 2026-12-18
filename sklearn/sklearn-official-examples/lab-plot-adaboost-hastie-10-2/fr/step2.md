# AdaBoost avec SAMME discret et SAMME.R réel

Dans cette étape, vous allez ajuster les classifieurs discrets `SAMME` et réels `SAMME.R` avec les mêmes données d'entraînement et les mêmes arbres de décision de profondeur 1 (une seule séparation et deux nœuds fils). Avec cette version, un avertissement de dépréciation concernant l'algorithme réel est attendu.

```python
from sklearn.ensemble import AdaBoostClassifier

ada_discrete = AdaBoostClassifier(
    estimator=dt_stump,
    learning_rate=learning_rate,
    n_estimators=n_estimators,
    algorithm="SAMME",
    random_state=1,
)
ada_discrete.fit(X_train, y_train)

ada_real = AdaBoostClassifier(
    estimator=dt_stump,
    learning_rate=learning_rate,
    n_estimators=n_estimators,
    algorithm="SAMME.R",
    random_state=1,
)
ada_real.fit(X_train, y_train)
```
