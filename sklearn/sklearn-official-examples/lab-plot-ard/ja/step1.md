# 合成データセットを生成する

このステップでは、100個のサンプルと100個の特徴量を持つデータセットを生成します。ガウスノイズを加える前に、ターゲットの生成に寄与する特徴量は10個だけです。scikit-learn 1.3以降、pandas、NumPy、Matplotlib、seabornを使い、セルを順に実行してください。サンプル数に対して特徴量が多いため、最小二乗法による推定は不安定になることがあります。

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
