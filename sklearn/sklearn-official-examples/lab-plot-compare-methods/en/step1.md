# Dataset Preparation

In this step, you will generate an S-curve with 500 points in three dimensions. Run each cell in the same notebook using scikit-learn 1.5 or later. The target dimension is two. Neighborhood-based methods will use twelve neighbors.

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
