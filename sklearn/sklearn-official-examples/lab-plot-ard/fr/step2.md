# Ajuster les régresseurs

Dans cette étape, vous allez ajuster une régression par moindres carrés ordinaires (OLS), une régression Ridge bayésienne et une régression à détermination automatique de pertinence (ARD). Enregistrez les coefficients estimés ainsi que les poids réels. Les deux estimateurs bayésiens enregistrent également leurs scores au cours de l'ajustement.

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
