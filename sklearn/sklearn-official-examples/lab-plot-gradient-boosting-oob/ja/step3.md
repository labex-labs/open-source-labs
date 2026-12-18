# 交差検証を使って最適な反復回数を推定する

このステップでは、学習セットを層化して5分割します。各モデルは各段階の後に確率を出力します。各段階での検証用ログ損失の平均を計算し、最小となる段階を選びます。配列のインデックスから木の本数を求めるには、1を加えます。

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
