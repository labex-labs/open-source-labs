# データを生成する

このステップでは、`make_classification` を使って、情報を持つ特徴量が3つ、クラスが2つの観測データを1,000件生成します。scikit-learn 1.3以降を使い、すべてのセルを1つのノートブックで実行してください。最後のテスト用に、観測データの20%を取り分けます。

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
