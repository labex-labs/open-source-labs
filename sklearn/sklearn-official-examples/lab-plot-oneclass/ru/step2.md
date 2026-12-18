# Обучение модели одноклассовой SVM

На этом шаге обучите `OneClassSVM`, используя только обучающие точки. С помощью обученной модели предскажите метки для всех трёх массивов. Метка `1` означает, что точка считается принадлежащей распределению (inlier), а `-1` — выбросом (outlier).

```python
# Fit the model
clf = svm.OneClassSVM(nu=0.1, kernel="rbf", gamma=0.1)
clf.fit(X_train)

# Predict the labels for the training data, regular novel observations, and abnormal novel observations
y_pred_train = clf.predict(X_train)
y_pred_test = clf.predict(X_test)
y_pred_outliers = clf.predict(X_outliers)
```
