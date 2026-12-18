# 使用 OOB 估计拟合分类器

在本步骤中，你将使用训练集拟合 `GradientBoostingClassifier`。设置 `subsample=0.7` 后，每个阶段都会使用 70% 的训练行；该阶段未使用的其余行用于估计袋外（OOB）损失。不同阶段使用的子集会发生变化。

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
