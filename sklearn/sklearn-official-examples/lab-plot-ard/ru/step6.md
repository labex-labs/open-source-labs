# Обучение моделей регрессии

На этом шаге обучите две модели на полиномиальных признаках десятой степени. По умолчанию модели регрессии также оценивают свободный член, поэтому полиномиальное расширение не включает отдельную постоянную колонку. Параметр `return_std=True` возвращает стандартное отклонение прогнозного распределения для каждой точки запроса.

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
