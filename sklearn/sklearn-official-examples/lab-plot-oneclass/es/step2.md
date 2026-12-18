# Ajustar el modelo SVM de una clase

En este paso ajustarás `OneClassSVM` usando únicamente los puntos de entrenamiento. Utiliza el modelo ajustado para predecir las etiquetas de los tres arrays. La etiqueta `1` indica un punto interno (inlier) y `-1` indica un valor atípico (outlier).

```python
# Fit the model
clf = svm.OneClassSVM(nu=0.1, kernel="rbf", gamma=0.1)
clf.fit(X_train)

# Predict the labels for the training data, regular novel observations, and abnormal novel observations
y_pred_train = clf.predict(X_train)
y_pred_test = clf.predict(X_test)
y_pred_outliers = clf.predict(X_outliers)
```
