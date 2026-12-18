# データセットの準備

このステップでは、3次元の空間に500点のS字カーブを生成します。scikit-learn 1.5以降を使い、同じNotebookで各セルを実行してください。目標とする次元数は2です。近傍に基づく手法では、近傍数に12を使います。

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
