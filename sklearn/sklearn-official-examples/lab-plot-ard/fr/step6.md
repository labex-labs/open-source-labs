# Ajuster les régresseurs

Dans cette étape, vous allez ajuster deux modèles utilisant des variables polynomiales de degré dix. Par défaut, les régresseurs ajustent une constante ; l'expansion ne comprend donc pas de colonne constante. L'option `return_std=True` renvoie l'écart-type de la distribution prédictive à chaque point de requête.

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
