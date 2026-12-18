# 必要なライブラリをインポートしてデータを生成する

このステップでは、NumPyを使って学習用の2つのクラスタを生成します。1つのNotebookでセルを順番に実行してください。通常のテストデータは学習データと同じ分布から生成します。一様分布からサンプリングした点はシミュレーション用の異常データですが、その一部がクラスタの内側に入ることもあります。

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
