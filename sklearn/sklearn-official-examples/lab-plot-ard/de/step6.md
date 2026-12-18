# Regressionsmodelle anpassen

In diesem Schritt passen Sie zwei Modelle mit polynomialen Merkmalen vom Grad zehn an. Da die Regressoren standardmäßig einen Achsenabschnitt anpassen, lässt die Entwicklung die konstante Spalte weg. Mit `return_std=True` gibt die Vorhersage für jeden Abfragepunkt die Standardabweichung der prädiktiven Verteilung zurück.

```python
ard_poly = make_pipeline(
    PolynomialFeatures(degree=10, include_bias=False),
    StandardScaler(),
    ARDRegression(),
).fit(X, y)
brr_poly = make_pipeline(
    PolynomialFeatures(degree=10, include_bias=False),
    StandardScaler(),
    BayesianRidge(),
).fit(X, y)

y_ard, y_ard_std = ard_poly.predict(X_plot, return_std=True)
y_brr, y_brr_std = brr_poly.predict(X_plot, return_std=True)
```
