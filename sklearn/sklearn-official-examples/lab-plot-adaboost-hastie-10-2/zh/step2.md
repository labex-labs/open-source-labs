# 使用离散 SAMME 和实数 SAMME.R 的 AdaBoost

本步骤将使用相同的训练数据和决策树桩拟合离散 `SAMME` 分类器与实数 `SAMME.R` 分类器。对于此版本，出现有关实数算法的弃用警告是预期行为。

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
