# 回帰モデルをフィットさせる

このステップでは、次数10の多項式特徴量を使って2つのモデルを学習させます。回帰器は既定で切片をフィットさせるため、多項式展開には定数列を含めません。`return_std=True` を指定すると、各クエリ点での予測分布の標準偏差が返されます。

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
