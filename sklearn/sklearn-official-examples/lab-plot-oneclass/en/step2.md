# Fit the one-class SVM model

In this step, you will fit `OneClassSVM` using only the training points. Use the fitted model to predict labels for the three arrays. A label of `1` means an inlier and `-1` means an outlier.

```python
# Fit the model
clf = svm.OneClassSVM(nu=0.1, kernel="rbf", gamma=0.1)
clf.fit(X_train)

# Predict the labels for the training data, regular novel observations, and abnormal novel observations
y_pred_train = clf.predict(X_train)
y_pred_test = clf.predict(X_test)
y_pred_outliers = clf.predict(X_outliers)
```
