# Regressionsmodelle anpassen

In diesem Schritt passen Sie Ordinary Least Squares (OLS), Bayesian Ridge und Automatic Relevance Determination (ARD) an. Speichern Sie die geschätzten Koeffizienten zusammen mit den tatsächlichen Gewichten. Die beiden Bayes'schen Schätzer speichern während der Anpassung außerdem ihre Scores.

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
