# 拟合回归器

在本步骤中，你将使用十次多项式特征拟合两个模型。回归器默认会拟合截距，因此特征扩展会省略常数列。设置 `return_std=True` 后，每个查询点都会返回其预测分布的标准差。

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
