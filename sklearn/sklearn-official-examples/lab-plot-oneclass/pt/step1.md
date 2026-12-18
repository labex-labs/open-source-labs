# Importar bibliotecas necessárias e gerar dados

Nesta etapa, você gerará com NumPy dois agrupamentos de pontos de treinamento. Execute as células em ordem, em um único notebook. Os pontos regulares de teste vêm da mesma distribuição. Os pontos amostrados uniformemente simulam anomalias, embora alguns possam cair dentro dos agrupamentos.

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
