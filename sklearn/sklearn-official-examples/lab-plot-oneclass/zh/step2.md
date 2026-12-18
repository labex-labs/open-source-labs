# 拟合单类 SVM 模型

在本步骤中，你将只使用训练点拟合 `OneClassSVM`，再用拟合后的模型分别预测三个数组的标签。标签 `1` 表示局内点，`-1` 表示离群点。

```python
# Fit the model
clf = svm.OneClassSVM(nu=0.1, kernel="rbf", gamma=0.1)
clf.fit(X_train)

# Predict the labels for the training data, regular novel observations, and abnormal novel observations
y_pred_train = clf.predict(X_train)
y_pred_test = clf.predict(X_test)
y_pred_outliers = clf.predict(X_outliers)
```
