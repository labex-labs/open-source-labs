# Ajustar los regresores

En este paso ajustarás dos modelos con características polinómicas de grado diez. Los regresores ajustan una intersección de forma predeterminada, por lo que la expansión omite la columna constante. Al establecer `return_std=True`, se devuelve la desviación estándar de la distribución predictiva en cada punto de consulta.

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
