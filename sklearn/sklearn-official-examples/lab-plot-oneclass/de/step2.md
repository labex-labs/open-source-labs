# One-Class-SVM-Modell anpassen

In diesem Schritt passen Sie `OneClassSVM` ausschließlich anhand der Trainingspunkte an. Verwenden Sie das angepasste Modell, um die Labels für alle drei Arrays vorherzusagen. Das Label `1` kennzeichnet einen Inlier, `-1` einen Ausreißer.

```python
# Fit the model
clf = svm.OneClassSVM(nu=0.1, kernel="rbf", gamma=0.1)
clf.fit(X_train)

# Predict the labels for the training data, regular novel observations, and abnormal novel observations
y_pred_train = clf.predict(X_train)
y_pred_test = clf.predict(X_test)
y_pred_outliers = clf.predict(X_outliers)
```
