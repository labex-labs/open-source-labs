# 選択したモデルをテストセットで評価する

このステップでは、選択した段階数とすべての学習データを使って、新しいモデルを学習させます。取り分けておいたテストデータで一度だけ評価します。このスコアはモデルの選択過程とは分けて扱います。

```python
selected = dict(params, n_estimators=best_n_estimators)
final_model = GradientBoostingClassifier(**selected)
final_model.fit(X_train, y_train)
test_loss = log_loss(y_test, final_model.predict_proba(X_test))
print("Test log loss:", round(test_loss, 3))
```
