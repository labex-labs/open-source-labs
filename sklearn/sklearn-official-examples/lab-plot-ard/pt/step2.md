# Ajustar os Regressores

Nesta etapa, você ajustará regressão por mínimos quadrados ordinários (OLS), regressão de Ridge Bayesiana e regressão por determinação automática de relevância (ARD). Salve os coeficientes ajustados junto com os pesos verdadeiros. Os dois estimadores bayesianos também registram suas pontuações durante o ajuste.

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
