# Ajustar os Regressores

Nesta etapa, você ajustará dois modelos com características polinomiais de grau 10. Por padrão, os regressores ajustam um intercepto; por isso, a expansão não inclui uma coluna constante. Definir `return_std=True` retorna o desvio padrão da distribuição preditiva em cada ponto consultado.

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
