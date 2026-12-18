# Anzahl der Fehler berechnen

In diesem Schritt zählen Sie die abgelehnten Trainingspunkte, die abgelehnten regulären Testpunkte und die simulierten Anomalien, die als Inlier eingestuft wurden. Vergleichen Sie jede Anzahl mit der Größe des jeweiligen Datensatzes.

```python
# Count the number of errors
n_error_train = y_pred_train[y_pred_train == -1].size
n_error_test = y_pred_test[y_pred_test == -1].size
n_error_outliers = y_pred_outliers[y_pred_outliers == 1].size
```
