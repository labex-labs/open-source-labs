# 1クラスSVMモデルを学習させる

このステップでは、学習データだけを使って `OneClassSVM` を学習させます。学習済みモデルで3つの配列のラベルを予測します。ラベル `1` は正常データ、`-1` は外れ値を表します。

```python
# Fit the model
clf = svm.OneClassSVM(nu=0.1, kernel="rbf", gamma=0.1)
clf.fit(X_train)

# Predict the labels for the training data, regular novel observations, and abnormal novel observations
y_pred_train = clf.predict(X_train)
y_pred_test = clf.predict(X_test)
y_pred_outliers = clf.predict(X_outliers)
```
