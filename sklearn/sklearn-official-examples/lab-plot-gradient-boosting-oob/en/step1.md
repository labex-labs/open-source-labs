# Generate Data

In this step, you will use `make_classification` to generate 1,000 observations with three informative features and two classes. Run all cells in one notebook with scikit-learn 1.3 or later. Reserve 20% of the observations for the final test.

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
