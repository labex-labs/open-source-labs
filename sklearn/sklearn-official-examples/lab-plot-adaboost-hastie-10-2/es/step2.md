# AdaBoost con SAMME discreto y SAMME.R real

En este paso, ajustarás el clasificador discreto `SAMME` y el clasificador de valores reales `SAMME.R` con los mismos datos de entrenamiento y los mismos árboles de decisión de profundidad uno. Con esta versión, es normal que aparezca una advertencia de obsolescencia sobre el algoritmo real.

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
