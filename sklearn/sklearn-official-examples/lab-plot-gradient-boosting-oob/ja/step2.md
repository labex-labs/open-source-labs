# OOB 推定付きの分類器を学習させる

このステップでは、`GradientBoostingClassifier` を学習セットに適合させます。`subsample=0.7` の場合、各段階で学習行の70%を使います。その段階で使われなかった行から、袋外（OOB）損失の推定値を得ます。使われる部分集合は段階ごとに変わります。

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
