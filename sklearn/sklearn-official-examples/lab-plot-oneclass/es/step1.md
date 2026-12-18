# Importar las bibliotecas necesarias y generar datos

En este paso generarás con NumPy dos grupos de puntos de entrenamiento. Ejecuta las celdas en orden dentro de un mismo notebook. Los puntos de prueba regulares proceden de la misma distribución. Los puntos muestreados uniformemente simulan anomalías, aunque algunos pueden caer dentro de los grupos.

```python
import numpy as np
import matplotlib.pyplot as plt
from sklearn import svm
from matplotlib.lines import Line2D

np.random.seed(42)

# Generate train data
X = 0.3 * np.random.randn(100, 2)
X_train = np.r_[X + 2, X - 2]

# Generate some regular novel observations
X = 0.3 * np.random.randn(20, 2)
X_test = np.r_[X + 2, X - 2]

# Generate some abnormal novel observations
X_outliers = np.random.uniform(low=-4, high=4, size=(20, 2))
```
