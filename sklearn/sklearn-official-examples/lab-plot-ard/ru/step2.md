# Обучение моделей регрессии

На этом шаге обучите модели обычного метода наименьших квадратов (OLS), байесовской гребневой регрессии и автоматического определения релевантности (ARD). Сохраните оценённые коэффициенты вместе с истинными весами. Во время обучения обе байесовские модели также записывают значения своей оценки.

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
