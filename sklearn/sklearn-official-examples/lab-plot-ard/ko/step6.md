# 회귀 모델 적합

이 단계에서는 10차 다항식 특징을 사용해 두 모델을 적합합니다. 회귀기는 기본적으로 절편을 적합하므로 특징 확장에는 상수 열을 포함하지 않습니다. `return_std=True`를 지정하면 각 질의 지점에서 예측 분포의 표준편차를 반환합니다.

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
