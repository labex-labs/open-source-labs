# 在测试集上评估选定的模型

在本步骤中，你将使用选定的阶段数和全部训练数据重新拟合一个新模型，并在保留的测试数据上评估一次。请将此分数与模型选择过程分开。

```python
selected = dict(params, n_estimators=best_n_estimators)
final_model = GradientBoostingClassifier(**selected)
final_model.fit(X_train, y_train)
test_loss = log_loss(y_test, final_model.predict_proba(X_test))
print("Test log loss:", round(test_loss, 3))
```
