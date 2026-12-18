# AdaBoost mit diskretem SAMME und reellwertigem SAMME.R

In diesem Schritt passen Sie die Klassifikatoren mit diskretem `SAMME` und reellwertigem `SAMME.R` anhand derselben Trainingsdaten und Entscheidungsstümpfe an. Bei dieser Version ist eine Deprecation-Warnung für den reellwertigen Algorithmus zu erwarten.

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
