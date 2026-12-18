# 데이터 준비

이 단계에서는 3차원 공간에 점 500개로 이루어진 S-곡선을 생성합니다. scikit-learn 1.5 이상을 사용하고 같은 노트북에서 각 셀을 순서대로 실행하세요. 목표 차원은 2입니다. 이웃 기반 방법에는 이웃 12개를 사용합니다.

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
