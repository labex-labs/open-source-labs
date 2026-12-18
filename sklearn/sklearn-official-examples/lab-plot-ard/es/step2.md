# Ajustar los regresores

En este paso ajustarás la regresión de mínimos cuadrados ordinarios (OLS), la regresión Ridge bayesiana y la regresión de determinación automática de relevancia (ARD). Guarda los coeficientes ajustados junto a los pesos reales. Durante el ajuste, los dos estimadores bayesianos también registran sus puntuaciones.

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
