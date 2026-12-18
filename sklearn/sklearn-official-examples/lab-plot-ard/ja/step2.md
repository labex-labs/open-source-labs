# 回帰モデルをフィットさせる

このステップでは、通常最小二乗法（OLS）、ベイズリッジ回帰、自動関連性決定（ARD）回帰を学習させます。学習済みの係数を真の重みと並べて保存します。2つのベイズ推定器は、フィッティング中のスコアも記録します。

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
