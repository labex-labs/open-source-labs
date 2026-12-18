# 生成数据

在本步骤中，你将使用 `make_classification` 生成 1,000 条观测数据，其中包含 3 个有信息量的特征和两个类别。请使用 scikit-learn 1.3 或更高版本，并在同一个 Notebook 中运行所有单元格。保留 20% 的观测数据作为最终测试集。

```python
import numpy as np
from sklearn.datasets import make_classification
from sklearn.model_selection import train_test_split

X, y = make_classification(n_samples=1000, n_features=3, n_informative=3,
                           n_redundant=0, n_classes=2, random_state=1)
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, stratify=y, random_state=1
)
```
