# 准备数据集

本步骤将在三维空间中生成包含 500 个点的 S 曲线。请在同一个 Notebook 中按顺序运行每个单元，并使用 scikit-learn 1.5 或更高版本。目标维数为 2，基于邻域的方法将使用 12 个邻居。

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
