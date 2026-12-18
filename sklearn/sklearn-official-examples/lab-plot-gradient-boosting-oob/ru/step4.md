# Оценка выбранной модели на тестовой выборке

На этом шаге обучите новую модель с выбранным числом этапов, используя все обучающие данные. Один раз оцените её на отложенной тестовой выборке. Не используйте эту оценку для выбора параметров или числа этапов.

```python
selected = dict(params, n_estimators=best_n_estimators)
final_model = GradientBoostingClassifier(**selected)
final_model.fit(X_train, y_train)
test_loss = log_loss(y_test, final_model.predict_proba(X_test))
print("Test log loss:", round(test_loss, 3))
```
