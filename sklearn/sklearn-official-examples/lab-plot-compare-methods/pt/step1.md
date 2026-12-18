# Preparação do Conjunto de Dados

Nesta etapa, você gerará uma curva S com 500 pontos em três dimensões. Execute cada célula no mesmo notebook usando scikit-learn 1.5 ou posterior. A dimensão de destino é 2. Os métodos baseados em vizinhança usarão 12 vizinhos.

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
