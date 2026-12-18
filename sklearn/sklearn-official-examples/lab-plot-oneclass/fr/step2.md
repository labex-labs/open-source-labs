# Ajuster le modèle de SVM à une classe

Dans cette étape, vous allez ajuster `OneClassSVM` en utilisant uniquement les points d'entraînement. Utilisez le modèle ajusté pour prédire les étiquettes des trois tableaux. L'étiquette `1` désigne un point considéré comme normal, et `-1` un point considéré comme aberrant.

```python
# Fit the model
clf = svm.OneClassSVM(nu=0.1, kernel="rbf", gamma=0.1)
clf.fit(X_train)

# Predict the labels for the training data, regular novel observations, and abnormal novel observations
y_pred_train = clf.predict(X_train)
y_pred_test = clf.predict(X_test)
y_pred_outliers = clf.predict(X_outliers)
```
