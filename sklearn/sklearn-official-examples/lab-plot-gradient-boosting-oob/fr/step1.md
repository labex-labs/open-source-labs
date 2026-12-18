# Générer les données

Dans cette étape, vous allez utiliser `make_classification` pour générer 1 000 observations, avec trois variables informatives et deux classes. Exécutez toutes les cellules dans un même notebook avec scikit-learn 1.3 ou une version ultérieure. Réservez 20 % des observations pour le test final.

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
