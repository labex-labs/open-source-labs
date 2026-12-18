# 離散SAMMEと実数値版SAMME.RでAdaBoostを学習する

このステップでは、同じ学習データと決定株を使って、離散版 `SAMME` と実数値版 `SAMME.R` の分類器を学習させます。このバージョンでは、実数値版アルゴリズムについて非推奨警告が表示されますが、これは想定どおりです。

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
