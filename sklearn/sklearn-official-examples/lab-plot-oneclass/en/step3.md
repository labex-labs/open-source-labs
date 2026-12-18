# Calculate the number of errors

In this step, you will count rejected training points, rejected regular test points and simulated anomalies classified as inliers. Compare each count with the size of its own dataset.

```python
# Count the number of errors
n_error_train = y_pred_train[y_pred_train == -1].size
n_error_test = y_pred_test[y_pred_test == -1].size
n_error_outliers = y_pred_outliers[y_pred_outliers == 1].size
```
