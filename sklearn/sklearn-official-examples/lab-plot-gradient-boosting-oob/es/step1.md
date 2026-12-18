# Generar datos

En este paso usarás `make_classification` para generar 1000 observaciones con tres características informativas y dos clases. Ejecuta todas las celdas en un mismo notebook con scikit-learn 1.3 o posterior. Reserva el 20 % de las observaciones para la prueba final.

```python
import numpy as np
from sklearn.datasets import make_classification
from sklearn.model_selection import train_test_split

X, y = make_classification(n_samples=1000, n_features=3, n_informative=3,
                           n_redundant=0, n_classes=2, random_state=1)
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, stratify=y, random_state=1
)
```
