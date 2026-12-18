# 拟合回归器

在本步骤中，你将分别拟合普通最小二乘法（OLS）、贝叶斯岭回归和自动相关性确定（ARD）回归。保存拟合得到的系数，并与真实权重一起查看。两种贝叶斯估计器还会记录拟合过程中的得分。

```python
import pandas as pd
from sklearn.linear_model import ARDRegression, LinearRegression, BayesianRidge

olr = LinearRegression().fit(X, y)
brr = BayesianRidge(compute_score=True, max_iter=30).fit(X, y)
ard = ARDRegression(compute_score=True, max_iter=30).fit(X, y)
df = pd.DataFrame(
    {
        "Weights of true generative process": true_weights,
        "ARDRegression": ard.coef_,
        "BayesianRidge": brr.coef_,
        "LinearRegression": olr.coef_,
    }
)
```
