# Preparación del conjunto de datos

En este paso generarás una curva S de 500 puntos en tres dimensiones. Ejecuta cada celda en el mismo notebook con scikit-learn 1.5 o posterior. La dimensión de destino es dos. Los métodos basados en vecindarios usarán doce vecinos.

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
