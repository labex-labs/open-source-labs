# AdaBoost с дискретным SAMME и вещественным SAMME.R

На этом шаге обучите дискретный классификатор `SAMME` и вещественный классификатор `SAMME.R` на одной и той же обучающей выборке с одинаковыми пнями решений. В этой версии ожидается предупреждение об устаревании вещественного алгоритма.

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
