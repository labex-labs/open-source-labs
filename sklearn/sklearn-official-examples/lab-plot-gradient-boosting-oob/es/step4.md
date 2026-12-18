# Evaluar el modelo seleccionado en el conjunto de prueba

En este paso ajustarás un modelo nuevo con el número de etapas elegido y todos los datos de entrenamiento. Evalúalo una sola vez con los datos de prueba reservados. Mantén esta puntuación separada del proceso de selección.

```python
selected = dict(params, n_estimators=best_n_estimators)
final_model = GradientBoostingClassifier(**selected)
final_model.fit(X_train, y_train)
test_loss = log_loss(y_test, final_model.predict_proba(X_test))
print("Test log loss:", round(test_loss, 3))
```
