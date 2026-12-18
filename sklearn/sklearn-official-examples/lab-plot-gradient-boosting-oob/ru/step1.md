# Генерация данных

На этом шаге с помощью `make_classification` создайте 1000 наблюдений с тремя информативными признаками и двумя классами. Выполняйте все ячейки в одной тетради, используя scikit-learn версии 1.3 или новее. Оставьте 20% наблюдений для итоговой тестовой выборки.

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
