# Calcular el número de errores

En este paso contarás los puntos de entrenamiento rechazados, los puntos de prueba regulares rechazados y las anomalías simuladas clasificadas como puntos internos. Compara cada recuento con el tamaño de su propio conjunto de datos.

```python
# Count the number of errors
n_error_train = y_pred_train[y_pred_train == -1].size
n_error_test = y_pred_test[y_pred_test == -1].size
n_error_outliers = y_pred_outliers[y_pred_outliers == 1].size
```
