# 회귀 모델 적합

이 단계에서는 최소제곱법(OLS), 베이지안 릿지 회귀, 자동 관련성 결정(ARD) 회귀를 적합합니다. 적합된 계수를 실제 가중치와 함께 저장합니다. 두 베이지안 추정기는 적합 과정에서 점수도 기록합니다.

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
