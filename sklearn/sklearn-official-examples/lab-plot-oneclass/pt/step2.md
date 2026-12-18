# Ajustar o modelo SVM de uma classe

Nesta etapa, você ajustará `OneClassSVM` usando apenas os pontos de treinamento. Use o modelo ajustado para prever os rótulos dos três arrays. O rótulo `1` indica um ponto dentro do padrão; `-1` indica um ponto anômalo.

```python
# Fit the model
clf = svm.OneClassSVM(nu=0.1, kernel="rbf", gamma=0.1)
clf.fit(X_train)

# Predict the labels for the training data, regular novel observations, and abnormal novel observations
y_pred_train = clf.predict(X_train)
y_pred_test = clf.predict(X_test)
y_pred_outliers = clf.predict(X_outliers)
```
