# 计算错误数量

在本步骤中，你将统计被判为离群点的训练点、被判为离群点的常规测试点，以及被判为局内点的模拟异常点。将每项错误数与对应数据集的大小进行比较。

```python
# Count the number of errors
n_error_train = y_pred_train[y_pred_train == -1].size
n_error_test = y_pred_test[y_pred_test == -1].size
n_error_outliers = y_pred_outliers[y_pred_outliers == 1].size
```
