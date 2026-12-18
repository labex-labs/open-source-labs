# AdaBoost with discrete SAMME and real SAMME.R

In this step, you will fit the discrete `SAMME` and real `SAMME.R` classifiers using the same training data and decision stumps. A deprecation warning about the real algorithm is expected with this version.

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
