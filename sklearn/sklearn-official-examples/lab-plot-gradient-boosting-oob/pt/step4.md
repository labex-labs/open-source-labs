# Avaliar o Modelo Selecionado no Conjunto de Teste

Nesta etapa, você ajustará um modelo novo usando o número de estágios escolhido e todos os dados de treinamento. Avalie-o uma única vez nos dados de teste reservados. Mantenha essa pontuação separada do processo de seleção.

```python
selected = dict(params, n_estimators=best_n_estimators)
final_model = GradientBoostingClassifier(**selected)
final_model.fit(X_train, y_train)
test_loss = log_loss(y_test, final_model.predict_proba(X_test))
print("Test log loss:", round(test_loss, 3))
```
