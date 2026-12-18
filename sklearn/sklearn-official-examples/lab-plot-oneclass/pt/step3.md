# Calcular o número de erros

Nesta etapa, conte os pontos de treinamento rejeitados, os pontos regulares de teste rejeitados e as anomalias simuladas classificadas como pontos dentro do padrão. Compare cada contagem com o tamanho do respectivo conjunto de dados.

```python
# Count the number of errors
n_error_train = y_pred_train[y_pred_train == -1].size
n_error_test = y_pred_test[y_pred_test == -1].size
n_error_outliers = y_pred_outliers[y_pred_outliers == 1].size
```
