# Gerar Dados

Nesta etapa, você usará `make_classification` para gerar 1.000 observações com três características informativas e duas classes. Execute todas as células em um único notebook com scikit-learn 1.3 ou posterior. Reserve 20% das observações para o teste final.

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
