# Daten generieren

In diesem Schritt verwenden Sie `make_classification`, um 1.000 Beobachtungen mit drei informativen Merkmalen und zwei Klassen zu erzeugen. Führen Sie alle Zellen in einem Notebook mit scikit-learn 1.3 oder höher aus. Reservieren Sie 20 % der Beobachtungen für den abschließenden Test.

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
