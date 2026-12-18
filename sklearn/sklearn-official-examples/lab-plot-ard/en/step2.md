# Fit the Regressors

In this step, you will fit ordinary least squares (OLS), Bayesian ridge and automatic relevance determination (ARD) regression. Save the fitted coefficients alongside the true weights. The two Bayesian estimators also record their scores during fitting.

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
