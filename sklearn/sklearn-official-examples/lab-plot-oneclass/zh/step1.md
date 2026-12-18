# 导入必要的库并生成数据

在本步骤中，你将使用 NumPy 生成两个训练数据簇。请在同一个 Notebook 中按顺序运行单元格。常规测试点来自相同的分布。均匀采样的点作为模拟异常；其中有些点也可能落在数据簇内部。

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
