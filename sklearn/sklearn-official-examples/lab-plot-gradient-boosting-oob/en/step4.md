# Evaluate the Selected Model on the Test Set

In this step, you will fit a fresh model using the chosen number of stages and all the training data. Evaluate it once on the reserved test data. Keep this score separate from the selection process.

```python
selected = dict(params, n_estimators=best_n_estimators)
final_model = GradientBoostingClassifier(**selected)
final_model.fit(X_train, y_train)
test_loss = log_loss(y_test, final_model.predict_proba(X_test))
print("Test log loss:", round(test_loss, 3))
```
