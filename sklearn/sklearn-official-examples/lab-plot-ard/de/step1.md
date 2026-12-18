# Synthetischen Datensatz erzeugen

In diesem Schritt erzeugen Sie 100 Stichproben mit jeweils 100 Merkmalen. Nur zehn Merkmale tragen zum Zielwert bei, bevor gaußsches Rauschen hinzugefügt wird. Führen Sie alle Zellen der Reihe nach mit scikit-learn 1.3 oder höher sowie pandas, NumPy, Matplotlib und seaborn aus. Da die Zahl der Merkmale im Verhältnis zur Stichprobenzahl hoch ist, können die Kleinste-Quadrate-Schätzungen instabil sein.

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
