# Bibliotheken importieren und Daten generieren

In diesem Schritt erzeugen Sie mit NumPy zwei Cluster von Trainingspunkten. Führen Sie die Zellen in einem Notebook der Reihe nach aus. Die regulären Testpunkte stammen aus derselben Verteilung. Die gleichverteilt gezogenen Punkte dienen als simulierte Anomalien, auch wenn einige davon innerhalb der Cluster liegen können.

```python
import numpy as np
import matplotlib.pyplot as plt
from sklearn import svm
from matplotlib.lines import Line2D

np.random.seed(42)

# Generate train data
X = 0.3 * np.random.randn(100, 2)
X_train = np.r_[X + 2, X - 2]

# Generate some regular novel observations
X = 0.3 * np.random.randn(20, 2)
X_test = np.r_[X + 2, X - 2]

# Generate some abnormal novel observations
X_outliers = np.random.uniform(low=-4, high=4, size=(20, 2))
```
