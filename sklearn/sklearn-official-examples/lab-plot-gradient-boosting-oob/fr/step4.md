# Évaluer le modèle sélectionné sur le jeu de test

Dans cette étape, vous allez ajuster un nouveau modèle avec le nombre d'étapes choisi et toutes les données d'entraînement. Évaluez-le une seule fois sur les données de test réservées. Gardez ce score distinct du processus de sélection.

```python
selected = dict(params, n_estimators=best_n_estimators)
final_model = GradientBoostingClassifier(**selected)
final_model.fit(X_train, y_train)
test_loss = log_loss(y_test, final_model.predict_proba(X_test))
print("Test log loss:", round(test_loss, 3))
```
