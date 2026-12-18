# Generar un conjunto de datos sintético

En este paso generarás 100 muestras con 100 características. Antes de añadir ruido gaussiano, solo diez características contribuyen al objetivo. Ejecuta las celdas en orden con scikit-learn 1.3 o posterior, pandas, NumPy, Matplotlib y seaborn. Como hay muchas características en relación con el número de muestras, las estimaciones de mínimos cuadrados pueden ser inestables.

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
