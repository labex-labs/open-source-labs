# 使用交叉验证估计最佳迭代次数

在本步骤中，你将对训练集使用五折分层交叉验证。每个模型都会在每个阶段产生概率。计算各阶段的平均验证对数损失，并选择损失最低的阶段。数组索引需要加 1，才能得到树的数量。

```python
from sklearn.metrics import log_loss
from sklearn.model_selection import StratifiedKFold

folds = StratifiedKFold(n_splits=5, shuffle=True, random_state=1)
losses = []
for train, valid in folds.split(X_train, y_train):
    model = GradientBoostingClassifier(**params)
    model.fit(X_train[train], y_train[train])
    losses.append([
        log_loss(y_train[valid], probabilities)
        for probabilities in model.staged_predict_proba(X_train[valid])
    ])

cv_scores = np.mean(losses, axis=0)
best_n_estimators = int(np.argmin(cv_scores)) + 1
print("Selected stages:", best_n_estimators)
```
