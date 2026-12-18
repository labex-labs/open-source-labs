# 生成合成数据集

在本步骤中，你将生成包含 100 个样本和 100 个特征的数据集。添加高斯噪声之前，只有 10 个特征会影响目标值。请使用 scikit-learn 1.3 或更高版本、pandas、NumPy、Matplotlib 和 seaborn，并按顺序运行所有单元格。与样本数相比，特征数很多，因此最小二乘估计可能不稳定。

```python
from sklearn.datasets import make_regression

X, y, true_weights = make_regression(
    n_samples=100,
    n_features=100,
    n_informative=10,
    noise=8,
    coef=True,
    random_state=42,
)
```
