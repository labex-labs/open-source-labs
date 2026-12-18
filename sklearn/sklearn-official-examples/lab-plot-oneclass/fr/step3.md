# Calculer le nombre d'erreurs

Dans cette étape, vous allez compter les points d'entraînement rejetés, les points de test réguliers rejetés et les anomalies simulées classées comme normales. Comparez chaque décompte à la taille du jeu de données correspondant.

```python
# Count the number of errors
n_error_train = y_pred_train[y_pred_train == -1].size
n_error_test = y_pred_test[y_pred_test == -1].size
n_error_outliers = y_pred_outliers[y_pred_outliers == 1].size
```
