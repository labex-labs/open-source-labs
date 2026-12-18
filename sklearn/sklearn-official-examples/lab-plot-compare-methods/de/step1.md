# Datensatz vorbereiten

In diesem Schritt erzeugen Sie eine S-Kurve mit 500 Punkten in drei Dimensionen. Führen Sie jede Zelle im selben Notebook mit scikit-learn 1.5 oder höher aus. Die Zieldimension beträgt zwei. Nachbarschaftsbasierte Verfahren verwenden zwölf Nachbarn.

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
