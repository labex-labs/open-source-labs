# Ausgewähltes Modell auf dem Testsatz bewerten

In diesem Schritt passen Sie mit der gewählten Anzahl von Stufen ein neues Modell anhand aller Trainingsdaten an. Bewerten Sie es einmal mit den zurückgehaltenen Testdaten. Halten Sie diesen Score von der Modellauswahl getrennt.

```python
selected = dict(params, n_estimators=best_n_estimators)
final_model = GradientBoostingClassifier(**selected)
final_model.fit(X_train, y_train)
test_loss = log_loss(y_test, final_model.predict_proba(X_test))
print("Test log loss:", round(test_loss, 3))
```
