# Импорт необходимых библиотек и генерация данных

На этом шаге с помощью NumPy создайте две группы обучающих точек. Выполняйте ячейки одной тетради по порядку. Обычные тестовые точки получаются из того же распределения, что и обучающие. Точки, равномерно выбранные из заданного диапазона, служат имитацией аномалий, хотя некоторые из них могут оказаться внутри кластеров.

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
