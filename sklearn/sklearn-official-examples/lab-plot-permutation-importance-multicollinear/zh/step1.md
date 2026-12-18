# 训练随机森林分类器

在本步骤中，你将加载威斯康星乳腺癌数据集并训练随机森林。请使用 Matplotlib 3.9 或更高版本，并在同一个 Notebook 中运行所有单元格。记录测试准确率，以便稍后与特征精简后的模型比较。

```python
from collections import defaultdict
import numpy as np
import matplotlib.pyplot as plt
from scipy.cluster import hierarchy
from scipy.spatial.distance import squareform
from scipy.stats import spearmanr
from sklearn.datasets import load_breast_cancer
from sklearn.ensemble import RandomForestClassifier
from sklearn.inspection import permutation_importance
from sklearn.model_selection import train_test_split

data = load_breast_cancer()
X, y = data.data, data.target
X_train, X_test, y_train, y_test = train_test_split(X, y, random_state=42)

clf = RandomForestClassifier(n_estimators=100, random_state=42)
clf.fit(X_train, y_train)
print("Accuracy on test data: {:.2f}".format(clf.score(X_test, y_test)))
```
