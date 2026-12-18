# Генерация синтетического набора данных

На этом шаге создайте 100 наблюдений с 100 признаками. На целевую переменную влияют только десять признаков, после чего добавляется гауссов шум. Выполняйте все ячейки по порядку, используя scikit-learn версии 1.3 или новее, pandas, NumPy, Matplotlib и seaborn. Поскольку признаков много относительно числа наблюдений, оценки метода наименьших квадратов могут быть нестабильными.

```python
from sklearn.datasets import make_regression

X, y, true_weights = make_regression(
    n_samples=100,
    n_features=100,
    n_informative=10,
    noise=8,
    coef=True,
    random_state=42,
)
```
