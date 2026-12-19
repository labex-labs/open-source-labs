# Методы опорных векторов (SVM)

В этом разделе вы познакомитесь с методом опорных векторов (SVM) и узнаете, как применять его для классификации. Цель SVM — найти гиперплоскость, которая разделяет точки разных классов с максимально возможным зазором.

#### Создание и обучение линейного SVM

```python
from sklearn import svm

svc = svm.SVC(kernel='linear')
svc.fit(iris_X_train, iris_y_train)
```

#### Создание и обучение SVM с разными ядрами

```python
svc_poly = svm.SVC(kernel='poly', degree=3)
svc_rbf = svm.SVC(kernel='rbf')

svc_poly.fit(iris_X_train, iris_y_train)
svc_rbf.fit(iris_X_train, iris_y_train)
```
