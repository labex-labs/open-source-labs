# Подготовка набора данных

На этом шаге создайте S-образную кривую из 500 точек в трёхмерном пространстве. Выполняйте все ячейки в одной тетради, используя scikit-learn версии 1.5 или новее. Целевая размерность — две. Методы, использующие окрестности точек, будут брать по 12 соседей.

```python
import matplotlib.pyplot as plt
from matplotlib import ticker

# unused but required import for doing 3d projections with matplotlib < 3.2
import mpl_toolkits.mplot3d  # noqa: F401

from sklearn import manifold, datasets

n_samples = 500
n_neighbors = 12
n_components = 2
S_points, S_color = datasets.make_s_curve(n_samples, random_state=0)

```
