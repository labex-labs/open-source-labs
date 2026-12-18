# Подсчёт ошибок

На этом шаге подсчитайте, сколько обучающих точек и обычных тестовых точек модель отвергла, а сколько смоделированных аномалий ошибочно отнесла к обычным точкам. Сравнивайте каждый результат с размером соответствующего набора данных.

```python
# Count the number of errors
n_error_train = y_pred_train[y_pred_train == -1].size
n_error_test = y_pred_test[y_pred_test == -1].size
n_error_outliers = y_pred_outliers[y_pred_outliers == 1].size
```
